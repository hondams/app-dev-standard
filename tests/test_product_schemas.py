import copy
import unittest
from pathlib import Path

import yaml
from jsonschema import Draft202012Validator, FormatChecker
from referencing import Registry, Resource


SCHEMA_DIR = Path(__file__).resolve().parents[1] / "schemas" / "design-model" / "01-product"


class UniqueKeyLoader(yaml.SafeLoader):
    def construct_mapping(self, node, deep=False):
        keys = set()
        for key_node, _ in node.value:
            key = self.construct_object(key_node, deep=deep)
            if key in keys:
                raise ValueError(f"Duplicate YAML key: {key}")
            keys.add(key)
        return super().construct_mapping(node, deep=deep)


def load_yaml(path):
    with path.open(encoding="utf-8") as stream:
        return yaml.load(stream, Loader=UniqueKeyLoader)


class ProductSchemaTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.schemas = {}
        resources = []
        for path in SCHEMA_DIR.glob("*.schema.yaml"):
            schema = load_yaml(path)
            schema["$id"] = path.as_uri()
            Draft202012Validator.check_schema(schema)
            cls.schemas[path.name.removesuffix(".schema.yaml")] = schema
            resources.append((path.as_uri(), Resource.from_contents(schema)))
        cls.registry = Registry().with_resources(resources)
        cls.metadata = {
            "id": "ITEM-001",
            "name": "Example",
            "status": "draft",
            "owner": "product-owner",
            "version": "1.0",
            "created_at": "2026-01-01T00:00:00Z",
            "updated_at": "2026-01-01T00:00:00Z",
        }
        cls.examples = {
            "product-vision": {
                "purpose": "Purpose", "target_users": ["Users"], "problem": "Problem",
                "value": "Value", "scope": {"in_scope": ["Orders"], "out_of_scope": []},
                "success_metrics": [{"name": "Time", "target": "Under 2 seconds",
                                     "measurement_method": "Measure response time"}],
            },
            "stakeholder": {"stakeholder_type": "role", "roles": ["Customer"]},
            "requirement": {"statement": "Display orders", "level": "software",
                            "type": "functional", "priority": "high"},
            "use-case": {"actor_ids": ["STK-001"], "preconditions": [], "trigger": "Request",
                         "main_flow": ["Display orders"], "postconditions": []},
            "business-rule": {"statement": "Only owners may view orders", "conditions": []},
            "acceptance-criterion": {
                "statement": "Response is within two seconds", "requirement_ids": ["REQ-001"],
                "conditions": ["Normal load"], "verification_method": "Performance test",
                "measurement": {"metric": "response time", "operator": "le", "value": 2,
                                "unit": "seconds", "conditions": "95th percentile"},
            },
            "requirement-relationship": {
                "source": {"entity_type": "requirement", "entity_id": "REQ-SW-001"},
                "target": {"entity_type": "requirement", "entity_id": "REQ-SYS-001"},
                "type": "derived-from",
            },
            "user-story": {"actor_id": "STK-001", "goal": "View orders", "benefit": "Track purchases"},
            "business-process": {
                "start_condition": "Order received", "end_condition": "Order fulfilled",
                "activities": [{"name": "Fulfill order", "responsible_stakeholder_ids": ["STK-001"]}],
            },
            "need": {"need_type": "stakeholder", "statement": "Track orders",
                     "expected_outcome": "Visibility", "stakeholder_ids": ["STK-001"]},
            "assumption": {"statement": "Orders have owners", "rationale": "Business policy"},
            "constraint": {"statement": "Follow retention rules", "scope": "Orders"},
            "requirement-specification": {
                "specification_type": "software", "scope": "Orders", "requirement_ids": ["REQ-001"],
            },
            "requirement-baseline": {
                "requirements": [{"id": "REQ-001", "version": "1.0"}],
                "approved_by": "product-owner", "approved_at": "2026-01-01T00:00:00Z",
            },
        }

    def validator(self, name):
        return Draft202012Validator(
            self.schemas[name], registry=self.registry, format_checker=FormatChecker()
        )

    def model(self, name):
        return {**self.metadata, **copy.deepcopy(self.examples[name])}

    def test_all_schemas_accept_example(self):
        self.assertEqual(set(self.schemas) - {"common"}, set(self.examples))
        for name in self.examples:
            with self.subTest(schema=name):
                self.validator(name).validate(self.model(name))

    def test_common_metadata_and_unknown_properties_are_validated(self):
        for name in self.examples:
            with self.subTest(schema=name):
                model = self.model(name)
                del model["id"]
                self.assertFalse(self.validator(name).is_valid(model))
                model = self.model(name)
                model["unexpected"] = True
                self.assertFalse(self.validator(name).is_valid(model))
                for field in self.schemas[name].get("required", []):
                    model = self.model(name)
                    del model[field]
                    self.assertFalse(self.validator(name).is_valid(model), field)
        model = self.model("requirement")
        model["id"] = "bad-id"
        self.assertFalse(self.validator("requirement").is_valid(model))

    def test_date_time_format(self):
        if "date-time" not in FormatChecker().checkers:
            self.skipTest("Install jsonschema[format] to validate date-time fields")
        model = self.model("requirement")
        model["created_at"] = "not-a-date"
        self.assertFalse(self.validator("requirement").is_valid(model))

    def test_requirement_level_and_type_are_independent(self):
        model = self.model("requirement")
        model["type"] = "security"
        self.validator("requirement").validate(model)
        model["level"] = "functional"
        self.assertFalse(self.validator("requirement").is_valid(model))

    def test_nested_and_conditional_constraints(self):
        model = self.model("acceptance-criterion")
        model["measurement"]["value"] = "two"
        self.assertFalse(self.validator("acceptance-criterion").is_valid(model))
        model = self.model("need")
        model["stakeholder_ids"] = []
        self.assertFalse(self.validator("need").is_valid(model))
        model["need_type"] = "business"
        self.validator("need").validate(model)
        model = self.model("requirement-baseline")
        del model["requirements"][0]["version"]
        self.assertFalse(self.validator("requirement-baseline").is_valid(model))
        model = self.model("requirement-relationship")
        model["target"]["entity_id"] = "invalid"
        self.assertFalse(self.validator("requirement-relationship").is_valid(model))
        model = self.model("requirement-relationship")
        model["source"]["entity_type"] = "design"
        model["target"]["entity_type"] = "test"
        self.assertFalse(self.validator("requirement-relationship").is_valid(model))

    def test_documented_yaml_example(self):
        readme = (SCHEMA_DIR / "README.md").read_text(encoding="utf-8")
        example = readme.split("```yaml\n", 1)[1].split("\n```", 1)[0]
        model = yaml.load(example, Loader=UniqueKeyLoader)
        self.validator("requirement").validate(model)


if __name__ == "__main__":
    unittest.main()
