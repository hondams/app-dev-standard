# ISO/IEC/IEEE 29148 Requirements Model

**Document ID:** STD-REQ-MODEL-29148  
**Version:** 1.0  
**Status:** Proposed  
**Standard:** ISO/IEC/IEEE 29148:2018  
**Language:** English identifiers / Japanese explanations

---

## 1. Purpose

### 1.1 Objective

This document defines a standardized information model for representing, managing, analyzing, and tracing requirements throughout the system and software life cycle.

The model is based on the principles of ISO/IEC/IEEE 29148:2018 and incorporates practical extensions for structured requirements engineering.

The objectives are:

- Define a common structure for requirements information.
- Establish consistent requirement classifications and abstraction levels.
- Define requirement attributes and metadata.
- Define relationships between requirements and other engineering information.
- Support bidirectional requirements traceability.
- Support requirements verification and validation.
- Support requirements change and configuration management.
- Enable machine-readable requirements repositories.
- Enable automated quality checks and consistency analysis.
- Support AI-assisted requirements engineering.

### 1.2 Scope

The model covers:

| Area | Scope |
|---|---|
| Business Needs | Business objectives, problems, opportunities |
| Stakeholder Needs | Needs and expectations of stakeholders |
| Stakeholder Requirements | Stakeholder-level requirements |
| System Requirements | System-level requirements |
| System Element Requirements | Subsystem and component requirements |
| Software Requirements | Software-level requirements |
| Quality Requirements | Performance, security, reliability, etc. |
| Constraints | Technical, organizational, regulatory constraints |
| Assumptions | Conditions assumed to be true |
| Risks | Uncertainties affecting requirements |
| Interfaces | External and internal interface requirements |
| Verification | Confirmation that requirements are well formed and fulfilled |
| Validation | Confirmation that requirements represent stakeholder needs |
| Traceability | Relationships across the engineering life cycle |
| Change Management | Requirement revisions and their impacts |

The model is applicable to software-intensive systems, information systems, hardware/software systems, and services.

### 1.3 Relationship to the Requirements Engineering Guideline

This document complements:

`iso-iec-ieee-29148-requirements-engineering-guideline.md`

The distinction is:

| Document | Responsibility |
|---|---|
| Requirements Engineering Guideline | Explains how to perform requirements engineering |
| Requirements Model | Defines what requirements information consists of and how it is structured |

The guideline defines engineering practices. This model defines the information architecture supporting those practices.

### 1.4 Conformance Categories

Requirements in this document are classified conceptually into:

- **STANDARD**: Concepts and information items grounded in ISO/IEC/IEEE 29148:2018.
- **RECOMMENDED**: Practical modeling conventions derived from the standard.
- **EXTENSION**: Additional capabilities introduced for automation, traceability, AI, and enterprise development.

These categories distinguish standard-based concepts from implementation decisions. They do not independently establish formal ISO conformity.

---

## 2. Fundamental Modeling Principles

### 2.1 Requirements as Structured Information

A requirement is not merely a sentence in a document.

It is a structured information entity containing:

- Identity
- Requirement statement
- Classification
- Abstraction level
- Context
- Rationale
- Source
- Stakeholder
- Priority
- Constraints
- Verification conditions
- Relationships
- Lifecycle state
- Change history

The requirement statement is only one attribute of the complete requirement entity.

### 2.2 Separation of Information and Presentation

The model shall separate the underlying requirements information from its presentation.

For example:

- A YAML repository may store requirement records.
- Markdown may present a Software Requirements Specification.
- A traceability report may display relationships.
- SQLite may provide search and analysis capabilities.

All these representations shall refer to the same underlying requirement identities.

A document is therefore a view of requirements information rather than necessarily the authoritative storage location.

### 2.3 Separation of Requirement and Design

A requirement defines what an entity must achieve or satisfy.

A design defines how the requirement is realized.

The model shall preserve this distinction.

Exceptions are permitted when an implementation technology, architectural constraint, or interface characteristic is itself a mandatory requirement.

### 2.4 Multi-Level and Recursive Modeling

Requirements may exist at different levels of system decomposition.

The model shall not assume a fixed number of levels.

A requirement may be decomposed into lower-level requirements, allocated to system elements, or refined into software requirements.

The same modeling mechanism shall support recursive decomposition.

### 2.5 Many-to-Many Relationships

Requirements relationships shall be modeled as a graph rather than a strict tree.

Examples:

- One stakeholder requirement may produce several system requirements.
- Several system requirements may contribute to one software requirement.
- One requirement may be realized by multiple design elements.
- One test case may verify several requirements.
- One requirement may require several verification methods.

The model shall support multiple parents and multiple children.

### 2.6 Fact, Derived Information, and Semantic Interpretation

Every information item should distinguish:

| Classification | Meaning |
|---|---|
| FACT | Directly provided or confirmed information |
| DERIVED | Information logically derived from established information |
| SEMANTIC_DERIVED | Information produced through interpretation, inference, or semantic analysis |
| PROPOSED | Information suggested but not yet confirmed |

This classification is particularly important when AI is used to extract or generate requirements.

---

## 3. Requirements Information Architecture

### 3.1 Conceptual Architecture

The requirements information model consists of the following logical layers.

```text
Requirements Information Model
│
├── 1. Context Layer
│   ├── Business Context
│   ├── System Context
│   ├── Operational Context
│   └── Environment
│
├── 2. Need Layer
│   ├── Business Needs
│   ├── Mission Needs
│   └── Stakeholder Needs
│
├── 3. Requirement Layer
│   ├── Stakeholder Requirements
│   ├── System Requirements
│   ├── System Element Requirements
│   ├── Software Requirements
│   └── Component Requirements
│
├── 4. Supporting Information Layer
│   ├── Stakeholders
│   ├── Business Rules
│   ├── Constraints
│   ├── Assumptions
│   ├── Risks
│   ├── Scenarios
│   ├── Use Cases
│   └── Interfaces
│
├── 5. Verification and Validation Layer
│   ├── Verification Methods
│   ├── Verification Cases
│   ├── Acceptance Criteria
│   ├── Validation Scenarios
│   ├── Evidence
│   └── Results
│
├── 6. Traceability Layer
│   ├── Requirement Relationships
│   ├── Allocation
│   ├── Realization
│   └── Verification Relationships
│
└── 7. Management Layer
    ├── Lifecycle Status
    ├── Approval
    ├── Baseline
    ├── Version
    ├── Change Request
    └── Audit History
```

### 3.2 Core Entity Model

The following entities form the core of the model.

| Entity | Description | Classification |
|---|---|---|
| BusinessNeed | Business or mission-level need | Core |
| StakeholderNeed | Need expressed by a stakeholder | Core |
| Requirement | A requirement at any abstraction level | Core |
| Stakeholder | Person, organization, or role with an interest | Core |
| Specification | Structured collection of requirements and related information | Core |
| BusinessRule | Rule governing business operations | Supporting |
| Constraint | Restriction on the system or its development | Supporting |
| Assumption | Condition accepted for analysis or planning | Supporting |
| Risk | Uncertainty that may affect requirements or outcomes | Supporting |
| Scenario | Description of an operational or usage situation | Supporting |
| UseCase | Structured description of interactions and outcomes | Supporting |
| Interface | Interaction boundary between entities | Supporting |
| VerificationCase | Method or case used to verify a requirement | Verification |
| ValidationCase | Method or case used to validate stakeholder needs | Validation |
| Evidence | Supporting proof or source material | Management |
| Relationship | Explicit association between information entities | Traceability |
| ChangeRequest | Request to change controlled information | Management |
| Baseline | Approved configuration of requirements information | Management |

A Requirement shall be modeled as a common entity, with requirement level and requirement category represented by controlled attributes.

Do not create completely independent data structures for business requirements, system requirements, and software requirements unless there is a specific technical reason.

### 3.3 Entity Separation

The following distinctions are mandatory modeling considerations.

| Distinction | Rule |
|---|---|
| Need vs Requirement | A need describes a desired outcome; a requirement specifies what must be satisfied. |
| Requirement vs Design | A requirement states what; a design states how. |
| Requirement vs Specification | A specification organizes requirements and associated information. |
| Requirement vs Business Rule | A business rule governs business behavior; a requirement may specify how a system enforces it. |
| Requirement vs Constraint | A constraint restricts acceptable solutions or behavior. |
| Verification vs Validation | Verification evaluates correctness and fulfillment; validation evaluates suitability for stakeholder needs. |
| Approval vs Baseline | Approval accepts content; baselining establishes a controlled configuration. |
| Source vs Evidence | A source is an origin of information; evidence supports a claim or decision. |

---

## 4. Requirements Abstraction Model

### 4.1 Requirement Levels

The model shall support the following recommended abstraction levels.

| Level | Identifier | Name | Description |
|---|---|---|---|
| L0 | BUSINESS | Business / Mission Needs | Why the initiative exists |
| L1 | STAKEHOLDER | Stakeholder Requirements | What stakeholders need |
| L2 | SYSTEM | System Requirements | What the system must accomplish |
| L3 | SYSTEM_ELEMENT | System Element Requirements | What subsystems or elements must accomplish |
| L4 | SOFTWARE | Software Requirements | What software must accomplish |
| L5 | COMPONENT | Component Requirements | What software components must accomplish |

These levels are a recommended modeling convention, not mandatory numbered levels defined by ISO/IEC/IEEE 29148.

Projects may introduce additional levels or omit unnecessary levels.

### 4.2 Level Definitions

#### L0: Business / Mission Needs

Describes the business motivation, mission objectives, problems, and desired outcomes.

Examples:

- Reduce manual processing.
- Improve operational efficiency.
- Improve information visibility.
- Meet regulatory obligations.

A business need should explain why an initiative is necessary.

#### L1: Stakeholder Requirements

Describes what stakeholders expect from the system or service.

Stakeholders may include:

- Customers
- End users
- Administrators
- Operators
- Maintainers
- Management
- External organizations
- Regulators

Stakeholder requirements should reflect the stakeholder perspective rather than prescribe an unnecessary technical solution.

#### L2: System Requirements

Defines the required behavior, capabilities, characteristics, interfaces, and constraints of the system as a whole.

The system boundary and interactions with the external environment must be identifiable.

#### L3: System Element Requirements

Defines requirements allocated to subsystems, hardware, software, human operations, external services, or other system elements.

#### L4: Software Requirements

Defines the behavior and characteristics that software must satisfy.

Examples include:

- Functional behavior
- External interfaces
- Data handling
- Performance
- Security
- Reliability
- Maintainability
- Operational behavior

#### L5: Component Requirements

Defines requirements allocated to specific software components or other implementation elements.

Component-level requirements should remain distinguishable from design decisions.

### 4.3 Requirement Derivation

The general derivation pattern is:

```text
Business Need
    |
    v
Stakeholder Requirement
    |
    v
System Requirement
    |
    v
System Element Requirement
    |
    v
Software Requirement
    |
    v
Component Requirement
```

This is a conceptual derivation path, not a mandatory linear workflow.

The actual model shall support:

- Many-to-many derivation.
- Partial allocation.
- Multiple system elements.
- Requirements satisfied by human activities.
- Requirements satisfied by operational procedures.
- Requirements satisfied by external systems.
- Requirements without a direct parent when justified.
- Requirements with multiple originating needs.

Every derived requirement should have an explicit rationale and derivation relationship.

### 4.4 Requirement Level and Requirement Type

Level and type are separate dimensions.

For example:

```yaml
id: REQ-SW-SEC-001
level: SOFTWARE
type: SECURITY
```

A software security requirement is therefore represented by:

- Level: SOFTWARE
- Type: SECURITY

The model shall not combine these dimensions into a single classification field.

---

## 5. Requirement Classification Model

### 5.1 Primary Requirement Categories

The following classification is recommended for practical software and systems development.

| Category | Identifier | Description |
|---|---|---|
| Functional | FUNCTIONAL | Required functions and behavior |
| Performance | PERFORMANCE | Response time, throughput, capacity |
| Usability | USABILITY | User interaction and usability |
| Reliability | RELIABILITY | Reliability characteristics |
| Availability | AVAILABILITY | Availability requirements |
| Security | SECURITY | Confidentiality, integrity, authentication, authorization |
| Safety | SAFETY | Prevention of hazardous conditions |
| Maintainability | MAINTAINABILITY | Maintainability characteristics |
| Portability | PORTABILITY | Portability across environments |
| Compatibility | COMPATIBILITY | Compatibility with other systems |
| Interface | INTERFACE | External and internal interfaces |
| Data | DATA | Data structure, quality, integrity, retention |
| Operational | OPERATIONAL | Operation, monitoring, backup, recovery |
| Regulatory | REGULATORY | Legal and regulatory obligations |
| Environmental | ENVIRONMENTAL | Execution and operating environment |
| Resource | RESOURCE | CPU, memory, storage, network resources |
| Scalability | SCALABILITY | Growth and scaling behavior |
| Interoperability | INTEROPERABILITY | Information exchange and cooperation |
| Constraint | CONSTRAINT | Mandatory restrictions |
| Other | OTHER | Other justified classifications |

This classification is a project-level taxonomy, not a verbatim list of ISO/IEC/IEEE 29148 requirement categories.

### 5.2 Functional Requirements

Functional requirements describe required system or software behavior.

Recommended subcategories:

- Data Input
- Data Output
- Data Processing
- Business Transaction
- Search
- Registration
- Update
- Deletion
- Authentication
- Authorization
- Notification
- Integration
- Reporting
- Workflow
- Batch Processing
- Event Processing

### 5.3 Quality Requirements

Quality requirements describe measurable characteristics of the system or software.

Recommended quality dimensions include:

- Performance
- Reliability
- Availability
- Security
- Usability
- Maintainability
- Portability
- Compatibility
- Scalability
- Interoperability
- Recoverability
- Accessibility

Quality requirements should be linked to the relevant functions, system elements, or operational scenarios whenever appropriate.

### 5.4 Constraints

Constraints shall be modeled independently from functional and quality classifications.

Recommended constraint categories:

- Technical Constraint
- Architecture Constraint
- Technology Constraint
- Platform Constraint
- Regulatory Constraint
- Contractual Constraint
- Organizational Constraint
- Budget Constraint
- Schedule Constraint
- Interface Constraint
- Operational Constraint

A constraint may also be expressed as a formal requirement when it specifies something the system or software shall satisfy.

The relationship between the constraint entity and the requirement entity must remain explicit.

---

## 6. Requirement Entity Schema

### 6.1 Core Attributes

Every Requirement shall have a stable identity and structured attributes.

| Attribute | Identifier | Required | Description |
|---|---|---|---|
| Requirement ID | id | Yes | Unique identifier |
| Name | name | Recommended | Short descriptive title |
| Statement | statement | Yes | Normative requirement statement |
| Level | level | Yes | Abstraction level |
| Type | type | Yes | Requirement category |
| Status | status | Yes | Lifecycle status |
| Priority | priority | Yes | Relative importance |
| Rationale | rationale | Recommended | Reason for the requirement |
| Source | source_ids | Recommended | Originating information |
| Stakeholders | stakeholder_ids | Recommended | Related stakeholders |
| Parent Requirements | parent_ids | Conditional | Derivation sources |
| Owner | owner | Yes | Responsible party |
| Verification Method | verification_methods | Conditional | Planned verification approach |
| Acceptance Criteria | acceptance_criteria | Conditional | Measurable acceptance conditions |
| Version | version | Yes | Requirement version |
| Created At | created_at | Yes | Creation timestamp |
| Updated At | updated_at | Yes | Last update timestamp |

### 6.2 Extended Attributes

The following attributes are recommended for enterprise-level requirements management.

| Attribute | Description |
|---|---|
| Description | Additional explanation |
| Context | Operational or business context |
| Assumptions | Associated assumptions |
| Constraints | Associated restrictions |
| Dependencies | Dependencies on other information |
| Risk IDs | Related risks |
| Derivation Type | Method of derivation |
| Allocation Targets | Intended system elements |
| Verification Case IDs | Related verification cases |
| Validation Case IDs | Related validation cases |
| Evidence IDs | Supporting evidence |
| Confidence | Confidence in the information |
| Criticality | Consequence of failure |
| Volatility | Likelihood of change |
| Feasibility | Feasibility assessment |
| Review Status | Review progress |
| Approval Status | Approval state |
| Baseline ID | Baseline membership |
| Change History | Revision history |
| Tags | Search and categorization labels |

### 6.3 Requirement Identity

Requirement IDs shall be:

- Unique within the defined project or repository scope.
- Stable across requirement revisions.
- Independent of the requirement statement.
- Independent of its current classification.
- Referenced consistently by related information.

Recommended format:

```text
REQ-{LEVEL}-{CATEGORY}-{SEQUENCE}
```

Examples:

```text
REQ-STK-FUN-001
REQ-SYS-FUN-001
REQ-SW-FUN-001
REQ-SW-SEC-001
REQ-SW-PERF-001
```

The identifier shall not be reused after deletion or retirement.

If a requirement is substantially redefined, its identity and versioning shall be managed according to the project's change policy.

### 6.4 Requirement Statement

A requirement statement should express one principal obligation.

Recommended English structure:

```text
The <subject> shall <required action or capability>
<under specified conditions>.
```

Recommended Japanese structure:

```text
<対象>は、<条件>において、<要求される動作・能力>を満たさなければならない。
```

Example:

```text
The system shall return customer search results
within 2 seconds for 95% of requests
under the defined operating load.
```

The following information should be defined where relevant:

- Subject
- Required behavior
- Operating conditions
- Input conditions
- Expected output
- Quantitative threshold
- Measurement conditions
- Exception conditions

The word shall should be reserved for mandatory requirements under the project's writing convention.

Ambiguous expressions such as the following should be avoided unless formally defined:

- Fast
- Easy
- User-friendly
- Sufficient
- Appropriate
- Normally
- As necessary
- High performance
- Reliable

---

## 7. Requirement Quality Model

### 7.1 Individual Requirement Characteristics

The model shall support evaluation of the following characteristics.

| Characteristic | Description |
|---|---|
| Necessary | The requirement is necessary to satisfy an identified need. |
| Appropriate | The requirement is defined at an appropriate level and does not impose unjustified design detail. |
| Unambiguous | The requirement has only one reasonable interpretation. |
| Complete | The requirement contains sufficient information for understanding and verification. |
| Singular | The requirement expresses one principal obligation. |
| Feasible | The requirement can be achieved within applicable constraints. |
| Verifiable | Fulfillment can be confirmed objectively. |
| Correct | The requirement accurately represents the intended need. |
| Conforming | The requirement follows established specification rules. |

These characteristics are grounded in the requirement-quality principles of ISO/IEC/IEEE 29148:2018.

### 7.2 Requirement Set Characteristics

Quality must also be evaluated at the collection level.

| Characteristic | Description |
|---|---|
| Complete | The requirement set covers the necessary scope. |
| Consistent | Requirements do not contain unresolved contradictions. |
| Feasible | The collection can be satisfied as a whole. |
| Comprehensible | The collection can be understood by its intended audience. |
| Validatable | The collection can be evaluated against stakeholder needs. |
| Verifiable | Fulfillment of the requirements can be confirmed. |
| Traceable | The origins and downstream relationships can be identified. |

### 7.3 Quality Assessment

Each characteristic should have an assessment result.

Recommended values:

```text
NOT_ASSESSED
PASS
FAIL
PARTIAL
NOT_APPLICABLE
```

Assessment records should contain:

- Characteristic
- Assessment result
- Assessment rationale
- Evidence
- Assessor
- Assessment date
- Assessment method
- Rule version, if automated

A quality score may be calculated for reporting purposes, but a high aggregate score must not conceal a critical failure.

### 7.4 Automated Quality Checks

Automated checks should cover:

1. Unique requirement ID.
2. Required attribute presence.
3. Valid classification.
4. Valid abstraction level.
5. Statement completeness.
6. Ambiguous terminology.
7. Multiple obligations.
8. Missing quantitative conditions.
9. Missing verification methods.
10. Missing acceptance criteria.
11. Missing rationale.
12. Missing source evidence.
13. Missing upstream traceability.
14. Duplicate requirements.
15. Conflicting requirements.
16. Invalid relationships.
17. Inconsistent terminology.
18. Invalid lifecycle transitions.

Human judgment remains necessary for correctness, feasibility, and stakeholder intent.

---

## 8. Relationship Model

### 8.1 Relationship Principles

Relationships shall be represented as independent entities.

A relationship shall not be stored only as an embedded parent ID when richer traceability information is needed.

The relationship entity shall support:

- Source entity
- Target entity
- Relationship type
- Rationale
- Evidence
- Relationship status
- Creation information
- Version

### 8.2 Core Relationship Types

| Relationship | Meaning |
|---|---|
| DERIVED_FROM | Derived from an upstream need or requirement |
| REFINED_FROM | Refines a higher-level requirement |
| DECOMPOSED_FROM | Decomposed from another requirement |
| ALLOCATED_TO | Allocated to a system element |
| REALIZED_BY | Realized by a design or implementation element |
| VERIFIED_BY | Verified by a verification case |
| VALIDATED_BY | Validated by a validation case |
| JUSTIFIED_BY | Supported by rationale or evidence |
| CONSTRAINED_BY | Restricted by a constraint |
| DEPENDS_ON | Depends on another information item |
| CONFLICTS_WITH | Conflicts with another requirement |
| DUPLICATES | Duplicates another requirement |
| SUPERSEDES | Replaces a previous requirement |
| RELATED_TO | General association |

### 8.3 Relationship Direction

The source and target directions shall have consistent semantics.

For example:

```text
REQ-SYS-001
    |
    | DERIVED_FROM
    v
REQ-STK-001
```

For clarity, it is often more intuitive to express the derivation relationship as:

```text
REQ-SW-001 DERIVED_FROM REQ-SYS-001
```

The formal relationship convention adopted by the repository shall be documented and used consistently.

### 8.4 Relationship Cardinality

The model shall support:

| Relationship | Cardinality |
|---|---|
| Requirement to Parent Requirement | 0..N |
| Requirement to Child Requirement | 0..N |
| Requirement to Stakeholder | 0..N |
| Requirement to Design Element | 0..N |
| Requirement to Verification Case | 0..N |
| Requirement to Evidence | 0..N |
| Requirement to Constraint | 0..N |
| Requirement to Risk | 0..N |

A requirement may have multiple relationships of the same type.

### 8.5 Relationship Entity

Recommended structure:

```yaml
id: REL-REQ-000001

source:
  entity_type: REQUIREMENT
  entity_id: REQ-SW-FUN-001

target:
  entity_type: REQUIREMENT
  entity_id: REQ-SYS-FUN-001

type: DERIVED_FROM

rationale: >
  The software requirement specifies the software behavior
  needed to satisfy the system requirement.

evidence_ids:
  - EVD-000001

status: ACTIVE

created_at: "2026-12-19T00:00:00Z"
version: 1
```

The example uses a source-to-target convention in which the source is the dependent or originating entity.

### 8.6 Traceability Coverage

The repository should be capable of identifying:

- Requirements without upstream justification.
- Requirements without downstream realization.
- Requirements without verification coverage.
- Stakeholder needs without corresponding requirements.
- Requirements with unresolved conflicts.
- Design elements without originating requirements.
- Test cases without associated requirements.

Not every requirement must have every relationship. Exceptions should be explicitly justified.

---

## 9. Stakeholder Model

### 9.1 Stakeholder Entity

A Stakeholder represents a person, organization, role, or group that has an interest in or influence over the system.

Recommended attributes:

| Attribute | Description |
|---|---|
| id | Unique identifier |
| name | Stakeholder name |
| type | Person, Organization, Role, Group |
| description | Stakeholder description |
| responsibilities | Responsibilities |
| interests | Relevant interests |
| concerns | Main concerns |
| authority | Decision-making authority |
| contact_reference | Reference to contact information |
| status | Current participation status |

### 9.2 Stakeholder Roles

Recommended stakeholder roles:

- Acquirer
- Customer
- End User
- Administrator
- Operator
- Maintainer
- Developer
- Supplier
- Regulator
- Security Officer
- Business Owner
- System Owner
- Project Manager

A single stakeholder may have multiple roles.

### 9.3 Stakeholder Relationships

Stakeholders may be associated with:

- Business Needs
- Stakeholder Needs
- Requirements
- Business Rules
- Constraints
- Risks
- Approval Decisions
- Validation Activities

The model should retain the identity of the person or organization responsible for confirming a requirement.

---

## 10. Supporting Information Models

### 10.1 Business Need

A BusinessNeed represents the business or mission-level motivation.

Attributes:

- id
- title
- description
- business_objective
- expected_outcome
- rationale
- stakeholder_ids
- source_ids
- priority
- status
- created_at
- updated_at

Business needs should be expressed independently of the implementation solution.

### 10.2 Stakeholder Need

A StakeholderNeed represents an expectation or problem identified from a stakeholder perspective.

Attributes:

- id
- title
- description
- stakeholder_ids
- context
- expected_outcome
- source_ids
- priority
- confidence
- status

A stakeholder need may be used to derive one or more stakeholder requirements.

### 10.3 Business Rule

A BusinessRule represents a policy, calculation, restriction, or condition governing business operations.

Recommended categories:

- Policy
- Regulation
- Calculation
- Validation
- Authorization
- Workflow
- Eligibility
- Data Integrity

Business rules should be independently identifiable and traceable to requirements that implement or enforce them.

### 10.4 Constraint

A Constraint defines a restriction affecting the acceptable system or solution space.

Attributes:

- id
- name
- description
- category
- scope
- source_ids
- affected_entity_ids
- rationale
- status

Constraints may be applicable at business, system, software, or component level.

### 10.5 Assumption

An Assumption represents a condition accepted as true for the purpose of requirements analysis or development.

Attributes:

- id
- statement
- rationale
- source_ids
- affected_entity_ids
- confidence
- validation_method
- status
- owner

Assumptions must be distinguishable from confirmed facts.

Assumptions that are later disproven shall trigger impact analysis.

### 10.6 Risk

A Risk represents uncertainty that may affect the achievement of requirements or system objectives.

Attributes:

- id
- description
- category
- probability
- impact
- severity
- mitigation
- contingency
- related_requirement_ids
- owner
- status

Risks shall be linked to affected requirements and decisions where appropriate.

### 10.7 Scenario

A Scenario describes a particular situation or sequence of interactions involving the system.

Recommended attributes:

- id
- title
- description
- actors
- preconditions
- trigger
- main_flow
- alternative_flows
- exceptions
- postconditions
- related_requirement_ids

Scenarios support stakeholder validation and requirements completeness analysis.

---

## 11. Verification and Validation Model

### 11.1 Verification

Verification determines whether requirements are well formed and whether the specified solution satisfies the requirements.

Recommended verification methods:

| Method | Description |
|---|---|
| INSPECTION | Examination of documents or artifacts |
| ANALYSIS | Analytical evaluation |
| DEMONSTRATION | Demonstration of behavior |
| TEST | Execution of tests |

One requirement may use multiple methods.

### 11.2 Validation

Validation confirms that requirements, individually and collectively, define the system that stakeholders actually need.

Recommended methods:

- Stakeholder Review
- User Evaluation
- Prototype Evaluation
- Scenario Evaluation
- Operational Simulation
- Business Process Evaluation
- Acceptance Evaluation

Verification and validation shall be represented separately.

### 11.3 Verification Case

Recommended attributes:

- id
- title
- objective
- related_requirement_ids
- method
- preconditions
- procedure
- expected_result
- acceptance_criteria
- test_environment
- evidence_ids
- result
- status

### 11.4 Acceptance Criteria

Acceptance criteria shall define objectively assessable conditions.

For quantitative requirements, define:

- Measurement target
- Threshold
- Measurement unit
- Measurement conditions
- Measurement period
- Measurement location
- Measurement method
- Pass/fail rule

For example:

```yaml
id: AC-001

metric: response_time
operator: LESS_THAN_OR_EQUAL
value: 2
unit: seconds

conditions:
  percentile: 95
  concurrent_users: 500
  dataset_size: 1000000

pass_condition: >
  At least 95 percent of qualifying requests
  complete within 2 seconds.
```

The values are illustrative and must be determined by the project.

### 11.5 Verification Lifecycle

```text
Requirement Defined
        |
        v
Verification Method Selected
        |
        v
Verification Case Prepared
        |
        v
Verification Executed
        |
        v
Evidence Collected
        |
        v
Result Evaluated
        |
        +---- PASS
        |
        +---- FAIL
        |
        +---- INCONCLUSIVE
```

A failed verification must be analyzed to determine whether the problem lies in the requirement, design, implementation, test procedure, or environment.

---

## 12. Specification Model

### 12.1 Specification as an Information Item

A Specification is a structured collection of requirements and related information.

It is not a separate type of requirement.

The specification may contain:

- Requirements
- Stakeholder information
- Context
- Constraints
- Assumptions
- Interfaces
- Scenarios
- Verification information
- Supporting references

### 12.2 Main Specification Types

The following information items are central to ISO/IEC/IEEE 29148.

| Specification | Identifier | Purpose |
|---|---|---|
| Business Requirements Specification | BRS | Business motivation and top-level business requirements |
| Stakeholder Requirements Specification | StRS | Stakeholder needs and requirements |
| System Requirements Specification | SyRS | System-level requirements |
| Software Requirements Specification | SRS | Software requirements |

ConOps and OpsCon provide important operational context and should be related to the relevant specifications.

The applicability and required content of these information items should be determined according to the project's life-cycle processes and scope.

### 12.3 Specification Entity

Recommended attributes:

```yaml
id: SPEC-SRS-001

type: SRS

title: Software Requirements Specification

scope:
  entity_type: SOFTWARE_SYSTEM
  entity_id: SYSTEM-001

requirement_ids:
  - REQ-SW-FUN-001
  - REQ-SW-SEC-001

version: 1.0

status: APPROVED

owner: ROLE-REQUIREMENTS-OWNER

created_at: "2026-12-19T00:00:00Z"
updated_at: "2026-12-19T00:00:00Z"
```

A specification may contain references to multiple requirements.

A requirement may appear in multiple specification views where appropriate.

### 12.4 Separation of Specification and Repository

The authoritative repository should maintain individual information entities.

Specifications should be generated or assembled from those entities.

This avoids inconsistent copies of the same requirement in different documents.

---

## 13. Lifecycle and Management Model

### 13.1 Requirement Lifecycle Status

Recommended requirement lifecycle states:

| Status | Description |
|---|---|
| DRAFT | Being created |
| IN_REVIEW | Under review |
| REVIEWED | Review completed |
| APPROVED | Approved |
| BASELINED | Included in an established baseline |
| IMPLEMENTED | Implementation completed |
| VERIFIED | Verification completed successfully |
| VALIDATED | Validation completed successfully |
| DEFERRED | Postponed |
| REJECTED | Rejected |
| SUPERSEDED | Replaced by another requirement |
| RETIRED | No longer applicable |

This is a proposed lifecycle model, not a mandatory state sequence defined by 29148.

### 13.2 Separation of Status Dimensions

Do not combine all management states into one status attribute.

Maintain separate dimensions.

| Dimension | Example values |
|---|---|
| Requirement Status | DRAFT, APPROVED, DEFERRED |
| Review Status | NOT_STARTED, IN_REVIEW, COMPLETED |
| Approval Status | PENDING, APPROVED, REJECTED |
| Verification Status | NOT_VERIFIED, PASS, FAIL |
| Validation Status | NOT_VALIDATED, PASS, FAIL |
| Baseline Status | NOT_BASELINED, BASELINED |

This prevents ambiguity when, for example, a requirement is approved but has not yet been baselined.

### 13.3 Version Management

Each requirement shall maintain version information.

A revision should preserve:

- Previous version
- Changed attributes
- Change reason
- Change request
- Change author
- Change timestamp
- Approval decision
- Impact analysis

Recommended version convention:

```text
MAJOR.MINOR
```

Example:

```text
1.0
1.1
1.2
2.0
```

The project shall define when a change is considered a major or minor revision.

### 13.4 Baseline Management

A baseline represents a controlled snapshot of requirements information.

Recommended baseline information:

- Baseline ID
- Baseline name
- Included requirement IDs
- Requirement versions
- Specification versions
- Approval references
- Creation date
- Responsible authority
- Change restrictions

A baseline should be immutable as a historical reference.

Changes should create a new baseline or a formally controlled successor configuration.

### 13.5 Change Request

A ChangeRequest should contain:

- ID
- Requester
- Description
- Reason
- Affected requirement IDs
- Proposed changes
- Impact analysis
- Risk assessment
- Cost and schedule impact
- Decision
- Approval
- Implementation status

Change management should evaluate downstream and upstream relationships.

### 13.6 Impact Analysis

The impact analysis should consider:

- Parent requirements
- Child requirements
- Stakeholder needs
- Business rules
- Constraints
- Architecture
- Design
- APIs
- Data structures
- User interfaces
- Implementation
- Test cases
- Security
- Operations
- Deployment
- Documentation

A requirement change must not be considered complete until relevant affected information has been reviewed.

---

## 14. Evidence and Provenance Model

### 14.1 Purpose

Requirements must be supported by identifiable sources and evidence.

The model should distinguish:

- Where the information originated.
- Why the requirement was created.
- Who confirmed it.
- How it was derived.
- What evidence supports it.
- Whether it was generated or interpreted by AI.

### 14.2 Evidence Entity

Recommended attributes:

| Attribute | Description |
|---|---|
| id | Unique evidence identifier |
| type | Evidence category |
| title | Evidence title |
| description | Evidence summary |
| source_uri | Original source location |
| source_reference | Document or section reference |
| content_hash | Integrity reference |
| created_at | Evidence creation time |
| owner | Responsible party |
| status | Evidence validity |

Examples:

- Stakeholder interview
- Meeting minutes
- Existing specification
- Contract
- Regulation
- Prototype evaluation
- Test report
- Operational measurement
- Approved decision

### 14.3 Provenance

Provenance records how information was obtained or generated.

Recommended attributes:

```yaml
provenance:
  origin_type: STAKEHOLDER_INPUT

  source_ids:
    - EVD-000001

  derivation_type: HUMAN_ANALYSIS

  created_by:
    actor_type: HUMAN
    actor_id: ROLE-REQUIREMENTS-ENGINEER

  confidence: HIGH

  review_status: REVIEWED

  approval_status: APPROVED
```

### 14.4 AI-Generated Information

When AI is involved, additional metadata should be recorded.

- Generation Agent
- Agent Version
- Model Identifier
- Prompt Version
- Rule Version
- Schema Version
- Input References
- Derivation Explanation
- Confidence
- Human Review Status
- Human Approval Status

AI-generated information shall not automatically become an approved requirement.

AI-generated proposals, derived information, and stakeholder-confirmed facts must remain distinguishable.

---

## 15. Recommended Machine-Readable Data Model

### 15.1 Data Format

Recommended architecture:

| Format | Responsibility |
|---|---|
| YAML | Authoritative structured information |
| JSON Schema | Structural and type validation |
| Markdown | Human-readable specifications and guidance |
| SQLite | Rebuildable search and analysis index |
| JSON | Interchange and API representation |

YAML should be treated as the authoritative source of requirements data if this repository architecture is adopted.

SQLite should be derived and reproducible.

### 15.2 Recommended Directory Structure

```text
requirements/
│
├── README.md
│
├── schemas/
│   ├── requirement.schema.json
│   ├── requirement-relationship.schema.json
│   ├── stakeholder.schema.json
│   ├── specification.schema.json
│   ├── constraint.schema.json
│   ├── assumption.schema.json
│   ├── risk.schema.json
│   ├── evidence.schema.json
│   ├── verification-case.schema.json
│   └── change-request.schema.json
│
├── information-elements/
│   ├── business-needs.yaml
│   ├── stakeholder-needs.yaml
│   ├── requirements.yaml
│   ├── stakeholders.yaml
│   ├── business-rules.yaml
│   ├── constraints.yaml
│   ├── assumptions.yaml
│   ├── risks.yaml
│   ├── scenarios.yaml
│   └── evidence.yaml
│
├── specifications/
│   ├── brs.md
│   ├── conops.md
│   ├── opscon.md
│   ├── strs.md
│   ├── syrs.md
│   └── srs.md
│
├── traceability/
│   ├── relationships.yaml
│   └── traceability-rules.yaml
│
├── verification/
│   ├── verification-cases.yaml
│   ├── validation-cases.yaml
│   ├── verification-methods.yaml
│   └── acceptance-criteria.yaml
│
├── management/
│   ├── requirements-management-plan.md
│   ├── change-requests.yaml
│   ├── baselines.yaml
│   └── approval-records.yaml
│
└── reports/
    ├── requirements-quality.md
    ├── traceability-report.md
    └── change-impact-report.md
```

This is a recommended implementation structure. Projects may split files by domain, subsystem, or other organizational boundaries.

### 15.3 Requirement YAML Example

```yaml
id: REQ-SW-FUN-001

name: Customer Registration

statement: >
  The system shall allow an authorized user
  to register customer information.

level: SOFTWARE

type: FUNCTIONAL

subtype: DATA_REGISTRATION

status: APPROVED

priority: HIGH

description: >
  This requirement defines the customer
  registration capability.

rationale: >
  Customer information must be maintained
  in the system to support business operations.

source_ids:
  - NEED-STK-001

stakeholder_ids:
  - STK-USER-001

parent_ids:
  - REQ-SYS-FUN-001

constraint_ids: []

assumption_ids: []

risk_ids: []

verification:
  methods:
    - TEST

  acceptance_criteria:
    - AC-CUST-001

  verification_case_ids:
    - VER-CUST-001

validation_case_ids:
  - VAL-CUST-001

relationships:
  - REL-REQ-000001

owner: ROLE-REQUIREMENTS-OWNER

review_status: COMPLETED

approval_status: APPROVED

version: 1.0

provenance:
  origin_type: DERIVED
  source_ids:
    - EVD-000001
  confidence: HIGH

created_at: "2026-12-19T00:00:00Z"

updated_at: "2026-12-19T00:00:00Z"
```

This example illustrates the proposed data structure. Exact schema definitions and controlled vocabularies should be maintained separately.

### 15.4 JSON Schema Responsibilities

JSON Schema should validate:

- Required properties
- Data types
- Enumeration values
- Identifier formats
- Nested object structures
- Array item structures
- Basic field constraints

JSON Schema alone is not sufficient to validate all engineering semantics.

Additional validation rules are needed for:

- Relationship target existence
- Unique IDs across files
- Valid lifecycle transitions
- Traceability consistency
- Parent-child level consistency
- Cyclic derivation detection
- Baseline integrity
- Requirement completeness
- Verification coverage

These checks should be implemented as semantic validation rules.

---

## 16. Traceability and Integration Model

### 16.1 End-to-End Traceability

The requirements repository should support the following traceability path:

```text
Business Need
    |
    v
Stakeholder Need
    |
    v
Stakeholder Requirement
    |
    v
System Requirement
    |
    v
Software Requirement
    |
    v
Architecture / Design
    |
    v
Implementation
    |
    v
Verification Case
    |
    v
Verification Result
```

Validation should also connect requirements to stakeholder needs and operational scenarios.

This model shall support reverse navigation from implementation and test results back to the original needs.

### 16.2 Engineering Integration

Requirements should be linked with the following information domains.

| Domain | Related Information |
|---|---|
| Business Analysis | Business objectives, processes, rules |
| Architecture | Architecture decisions, elements, interfaces |
| Design | Components, modules, data models |
| Implementation | Source code, APIs, configuration |
| Data Engineering | Entities, tables, data flows |
| UI Engineering | Screens, controls, navigation |
| Security Engineering | Threats, controls, security analysis |
| Testing | Test plans, cases, procedures, results |
| Release | Release scope and acceptance |
| Deployment | Infrastructure and environment |
| Operations | Monitoring, support, recovery |

The model should not absorb all these domains into the Requirement entity.

They should remain independent information models connected through typed relationships.

### 16.3 Relationship to Other Development Standards

The requirements model should provide integration points for:

- ISO/IEC/IEEE 42010: Architecture descriptions.
- ISO/IEC/IEEE 15288: System life-cycle processes.
- ISO/IEC/IEEE 12207: Software life-cycle processes.
- ISO/IEC/IEEE 15289: Life-cycle information items.
- ISO/IEC/IEEE 26514: Information for users.
- ISO/IEC 25030: Quality requirements.
- ISO/IEC 25040: Quality evaluation.
- ISO/IEC/IEEE 29119: Software testing.
- ISO/IEC/IEEE 24765: Systems and software engineering vocabulary.

Each standard should retain its own scope. The requirements model provides common references and traceability rather than replacing the other standards.

---

## 17. Requirements Model Validation Rules

The repository should implement a rule-based validation framework.

### 17.1 Structural Rules

| Rule ID | Rule | Severity |
|---|---|---|
| RM-001 | Every requirement must have a unique ID. | ERROR |
| RM-002 | Every requirement must have a statement. | ERROR |
| RM-003 | Every requirement must have a valid level. | ERROR |
| RM-004 | Every requirement must have a valid type. | ERROR |
| RM-005 | Every requirement must have a valid status. | ERROR |
| RM-006 | Every requirement must have a version. | ERROR |
| RM-007 | Every relationship must have valid source and target IDs. | ERROR |
| RM-008 | Every controlled value must belong to its defined vocabulary. | ERROR |

### 17.2 Semantic Rules

| Rule ID | Rule | Severity |
|---|---|---|
| RM-101 | A derived requirement should have an upstream justification. | WARNING |
| RM-102 | A requirement should be assigned to an appropriate abstraction level. | WARNING |
| RM-103 | A requirement should express one principal obligation. | WARNING |
| RM-104 | A requirement should be objectively verifiable. | WARNING |
| RM-105 | Quantitative requirements should define measurement conditions. | WARNING |
| RM-106 | Requirements should not contradict each other. | ERROR |
| RM-107 | Requirements should not contain unresolved duplicate definitions. | WARNING |
| RM-108 | Requirements should distinguish constraints from design decisions. | WARNING |
| RM-109 | Assumptions should be traceable and reviewable. | WARNING |
| RM-110 | Critical requirements should have defined verification coverage. | WARNING |

### 17.3 Traceability Rules

| Rule ID | Rule | Severity |
|---|---|---|
| RM-201 | Child requirements should identify their derivation source. | WARNING |
| RM-202 | Derived requirements should have a rationale. | WARNING |
| RM-203 | Allocated requirements should identify their target element. | WARNING |
| RM-204 | Requirements should have appropriate verification relationships. | WARNING |
| RM-205 | Design elements should be traceable to originating requirements where applicable. | WARNING |
| RM-206 | Verification cases should reference valid requirements. | ERROR |
| RM-207 | Superseded requirements should identify their successor where applicable. | WARNING |
| RM-208 | Derivation relationships should not contain unexplained cycles. | ERROR |

### 17.4 Management Rules

| Rule ID | Rule | Severity |
|---|---|---|
| RM-301 | Approved requirements must have an approval record. | ERROR |
| RM-302 | Baselined requirements must have a baseline reference. | ERROR |
| RM-303 | Requirement modifications must preserve revision history. | ERROR |
| RM-304 | Change requests must have a decision record before implementation. | ERROR |
| RM-305 | Critical changes must trigger impact analysis. | WARNING |
| RM-306 | AI-generated requirements must retain provenance. | ERROR |

Severity and applicability should be configurable according to project criticality and governance policies.

---

## 18. AI-Assisted Requirements Engineering

### 18.1 AI Integration Principles

AI may support requirements engineering through:

- Requirements extraction
- Requirements classification
- Requirements decomposition
- Requirement statement improvement
- Ambiguity detection
- Duplicate detection
- Conflict detection
- Traceability proposal
- Verification criteria generation
- Impact analysis
- Specification generation
- Quality assessment

AI should assist engineering activities rather than replace stakeholder decisions.

### 18.2 AI Information Classification

AI outputs should be classified as:

| Classification | Meaning |
|---|---|
| EXTRACTED | Directly extracted from source information |
| DERIVED | Derived through explicit reasoning |
| INFERRED | Produced through interpretation |
| PROPOSED | Suggested as a candidate |
| HUMAN_CONFIRMED | Confirmed by an authorized human |
| APPROVED | Formally approved |

These classifications should not be confused with the lifecycle status of a requirement.

### 18.3 AI Quality Assurance

The AI workflow should be:

```text
Source Information
       |
       v
AI Extraction
       |
       v
Candidate Requirements
       |
       v
Classification and Decomposition
       |
       v
Automated Structural Validation
       |
       v
Semantic Quality Assessment
       |
       v
Traceability Analysis
       |
       v
Human Review
       |
       v
Human Approval
       |
       v
Requirements Repository
```

AI shall not autonomously establish an approved baseline without the required authorization.

### 18.4 Reproducibility

For AI-generated information, retain:

- Model identifier
- Agent version
- Prompt version
- Schema version
- Rule version
- Source version
- Execution identifier
- Input references
- Output references
- Human decision

This makes it possible to explain and reproduce the generation process as far as the underlying tools and models permit.

---

## 19. Recommended Minimum Implementation

The complete model need not be implemented at once.

The following implementation sequence is recommended.

### Level 1: Basic Requirements Repository

Implement:

- Requirement
- Requirement ID
- Requirement statement
- Requirement level
- Requirement type
- Status
- Priority
- Owner
- Version

### Level 2: Requirements Quality

Add:

- Requirement quality characteristics
- Rationale
- Source
- Stakeholder
- Verification method
- Acceptance criteria
- Quality assessment

### Level 3: Traceability

Add:

- Business Need
- Stakeholder Need
- Requirement relationships
- Parent-child derivation
- Design relationships
- Verification relationships
- Traceability reports

### Level 4: Requirements Management

Add:

- Approval records
- Baselines
- Change requests
- Revision history
- Impact analysis
- Risk management

### Level 5: Machine-Readable Validation

Add:

- JSON Schema
- Controlled vocabularies
- Semantic validation rules
- Relationship validation
- Automated quality reports
- Rebuildable SQLite index

### Level 6: AI Integration

Add:

- AI extraction
- AI classification
- AI decomposition
- AI quality analysis
- AI traceability proposals
- AI change impact analysis
- Human approval workflow

This maturity sequence is a recommended implementation roadmap, not a maturity model specified by ISO/IEC/IEEE 29148.

---

## 20. Design Decisions and Recommendations

The following decisions are recommended for adopting this model as an organizational standard.

| ID | Decision | Recommendation |
|---|---|---|
| RM-DEC-001 | Common Requirement Entity | Adopt |
| RM-DEC-002 | Separate Level and Type | Adopt |
| RM-DEC-003 | Flexible Requirement Hierarchy | Adopt |
| RM-DEC-004 | Many-to-Many Traceability | Adopt |
| RM-DEC-005 | Separate Need and Requirement | Adopt |
| RM-DEC-006 | Separate Requirement and Specification | Adopt |
| RM-DEC-007 | Separate Verification and Validation | Adopt |
| RM-DEC-008 | Separate Approval and Baseline | Adopt |
| RM-DEC-009 | Explicit Evidence and Provenance | Adopt |
| RM-DEC-010 | YAML as Authoritative Data | Adopt |
| RM-DEC-011 | JSON Schema for Structural Validation | Adopt |
| RM-DEC-012 | SQLite as Derived Index | Adopt |
| RM-DEC-013 | AI Outputs Require Human Governance | Adopt |
| RM-DEC-014 | Typed Relationship Graph | Adopt |
| RM-DEC-015 | Independent Lifecycle Dimensions | Adopt |

### 20.1 Important Modeling Decisions

**Decision 1: Do not make requirements a rigid hierarchy.**

The model must support system structures and derivation relationships that differ between projects.

**Decision 2: Do not combine requirement classification and abstraction level.**

A security requirement may exist at stakeholder, system, software, or component level.

**Decision 3: Do not store all information in a single Requirement object.**

Stakeholders, risks, constraints, evidence, verification cases, and specifications should be independently identifiable entities.

**Decision 4: Do not make the specification document the only source of truth.**

Structured information should be authoritative, and documents should be generated as views.

**Decision 5: Do not treat traceability as only a parent-child relationship.**

Requirements engineering requires relationships with architecture, implementation, verification, validation, evidence, and change information.

**Decision 6: Do not equate AI-generated information with approved information.**

Information provenance, human review, and authorization must remain explicit.

---

## 21. References

### 21.1 Primary Standard

1. ISO/IEC/IEEE 29148:2018  
   Systems and software engineering — Life cycle processes — Requirements engineering.

   https://www.iso.org/standard/72089.html

2. ISO/IEC/IEEE 29148:2018 Standard Preview

   https://www.iso.org/obp/ui?_escaped_fragment_=iso%3Astd%3Aiso-iec-ieee%3A29148%3Aed-2%3Av1%3Aen

3. IEEE Standards Association — 29148-2018

   https://standards.ieee.org/ieee/29148/6937/

### 21.2 Related Standards

4. ISO/IEC/IEEE 15288 — System Life Cycle Processes.

5. ISO/IEC/IEEE 12207 — Software Life Cycle Processes.

6. ISO/IEC/IEEE 15289 — Life Cycle Information Items.

7. ISO/IEC/IEEE 42010 — Architecture Description.

8. ISO/IEC/IEEE 26514 — Design and Development of Information for Users.

9. ISO/IEC 25030 — Quality Requirements.

10. ISO/IEC 25040 — Quality Evaluation.

11. ISO/IEC/IEEE 29119 — Software Testing.

12. ISO/IEC/IEEE 24765 — Systems and Software Engineering Vocabulary.

### 21.3 Practical Reference Materials

13. INCOSE Systems Engineering Handbook.

14. INCOSE Guide for Writing Requirements.

15. NASA Systems Engineering Handbook.

16. Systems Engineering Body of Knowledge (SEBoK).

These materials provide complementary practical guidance. They should not be treated as substitutes for the normative requirements of ISO/IEC/IEEE 29148.

---

## 22. Standard Status and Maintenance

### 22.1 Applicable Edition

The baseline for this model is ISO/IEC/IEEE 29148:2018, Edition 2.

According to the ISO publication information:

- Published: November 2018.
- Confirmed: 2024.
- Revision: Under development as of December 2026.

The next edition must not be treated as an approved replacement until formally published.

The organization should monitor the revision and conduct a controlled gap analysis when the new edition becomes available.

### 22.2 Maintenance Policy

This model should be maintained independently of the underlying standard edition.

Changes should be classified as:

- Standard alignment update
- Model structure update
- Attribute update
- Relationship update
- Classification update
- Schema update
- Implementation extension

Each change should document:

- Reason
- Affected entities
- Compatibility impact
- Migration requirements
- Approval
- Effective version

### 22.3 Version History

| Version | Date | Description |
|---|---|---|
| 1.0 | 2026-12-19 | Initial proposed requirements information model |

---

## 23. Final Model Definition

The ISO/IEC/IEEE 29148 Requirements Model shall be implemented as a structured, extensible, traceable information model.

Its essential characteristics are:

1. Requirements are structured information entities, not merely document statements.
2. Requirements have independent identity, level, type, attributes, and lifecycle state.
3. Requirements are derived from needs and stakeholder expectations.
4. Requirements may be decomposed and allocated across multiple system levels.
5. Requirements relationships form a many-to-many graph.
6. Specifications are organized views of requirements information.
7. Verification and validation are separate engineering concerns.
8. Evidence and provenance provide justification and information origin.
9. Baselines and changes are managed independently from requirement content.
10. Structured information is authoritative and human-readable documents are generated from it.
11. Automated validation enforces structural and semantic consistency.
12. AI may assist requirements engineering but does not replace human accountability.

The resulting model provides the foundation for an integrated requirements information repository connecting business needs, stakeholder requirements, system requirements, software requirements, architecture, design, implementation, testing, and operations.

**The central design principle is to manage requirements as a connected, versioned, evidence-backed engineering information model throughout the entire system and software life cycle.**
