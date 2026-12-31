# 製品・要求モデルのスキーマ

このディレクトリには、`design-model/01-product/` のYAMLを検証する、YAML形式のJSON Schema（Draft 2020-12）を置きます。以下の分類と優先度は導入の目安であり、すべてのモデルの作成を必須にするものではありません。各プロジェクトで適用対象を決めてください。

モデル間の役割と関係の概要は、[製品・要求データモデル](../../../docs/01-product/product-data-model.md)を参照してください。

## スキーマ一覧

| 対象名 | スキーマ | 優先度 | 管理対象 |
| --- | --- | --- | --- |
| `product-vision` | [product-vision.schema.yaml](product-vision.schema.yaml) | 優先 | 製品の目的、スコープ、成功指標 |
| `stakeholder` | [stakeholder.schema.yaml](stakeholder.schema.yaml) | 優先 | 利害関係者と役割 |
| `requirement` | [requirement.schema.yaml](requirement.schema.yaml) | 優先 | 各抽象度・種別の要求 |
| `use-case` | [use-case.schema.yaml](use-case.schema.yaml) | 優先 | 利用シナリオとフロー |
| `business-rule` | [business-rule.schema.yaml](business-rule.schema.yaml) | 優先 | 業務上の規則 |
| `acceptance-criterion` | [acceptance-criterion.schema.yaml](acceptance-criterion.schema.yaml) | 優先 | 要求の受入条件 |
| `requirement-relationship` | [requirement-relationship.schema.yaml](requirement-relationship.schema.yaml) | 優先 | 要求を含むトレーサビリティ関係 |
| `user-story` | [user-story.schema.yaml](user-story.schema.yaml) | 条件付き | 利用者の目的と価値 |
| `business-process` | [business-process.schema.yaml](business-process.schema.yaml) | 条件付き | 業務活動の順序と責任 |
| `need` | [need.schema.yaml](need.schema.yaml) | 条件付き | 業務・ステークホルダーのニーズ |
| `assumption` | [assumption.schema.yaml](assumption.schema.yaml) | 条件付き | 要求分析の前提 |
| `constraint` | [constraint.schema.yaml](constraint.schema.yaml) | 条件付き | 独立した制約 |
| `requirement-specification` | [requirement-specification.schema.yaml](requirement-specification.schema.yaml) | 条件付き | 要求仕様書の構成と収録対象 |
| `requirement-baseline` | [requirement-baseline.schema.yaml](requirement-baseline.schema.yaml) | 条件付き | 承認時点の要求IDと版 |

[common.schema.yaml](common.schema.yaml) は共通定義であり、単独のモデルには適用しません。各スキーマの `required` が必須項目です。未定義のプロパティは許可しません。モデルの構造を変更する場合は、対応するスキーマを先に更新してください。

## 配置と命名

- 正本は、対象名ごとに `design-model/01-product/<対象名>/<ID>.yaml` とします。1ファイルに1情報要素を記載します。対象名は上表の値をそのまま使用します。
- `ID` はモデルの `id` と完全一致させます。形式は英大文字・数字のハイフン区切り（例: `REQ-SW-001`）です。IDは全領域で一意にし、名前や配置の変更時も維持します。接頭辞による種別判定は必須ではありません。
- 生成Markdownは `docs/01-product/generated/<対象名>/<ID>.md` とします。入力YAMLと1対1に対応させ、生成物に自動生成であることと入力YAMLのパスを記載します。生成文書は直接編集しません。
- 例えば `design-model/01-product/requirement/REQ-SW-001.yaml` は `requirement.schema.yaml` で検証し、生成先は `docs/01-product/generated/requirement/REQ-SW-001.md` です。異なる出力形式や複数モデルをまとめた文書が必要な場合は、衝突しない出力名と入力の対応を別途定めます。
- この規約は命名・配置を定めるもので、生成ツールの提供や、全ファイルを生成することを意味しません。

## モデルの使い方

全モデルの `id`、`name`、`status`、`owner`、`version`、`created_at`、`updated_at` は必須です。`status` は情報要素の文書上の状態です。`owner` は責任者または責任を持つ役割、`version` は文字列、日時はタイムゾーンを含むRFC 3339文字列とします。YAMLでは日時と版を引用符で囲んでください。

要求の `level` と `type` は独立した分類です。例えばソフトウェアのセキュリティ要求は `level: software`、`type: security` とします。ユーザー要求は適切な抽象度の要求として表現し、ユーザーストーリーとは区別します。受入条件は `requirement_ids` で対象要求を参照し、定量条件では `measurement` に指標・比較演算子・数値・単位・測定条件を記録できます。`le` は以下、`ge` は以上を意味します。

`actor_id`、`actor_ids` および `responsible_stakeholder_ids` はステークホルダーIDです。配列によるフローや業務活動は記載順を実行順とします。分岐・例外はユースケースの代替・例外フロー等で説明してください。業務プロセスの配列は複雑な並列・分岐を厳密に表すグラフではありません。

参照先はIDで管理し、内容を複製しません。単純な関連は各モデルの `*_ids` を使い、導出・実現・検証など方向や根拠が必要な関係は `requirement-relationship` を使います。同一の関係を両方に重複記録しません。関係の方向は `source` から `target` で、少なくとも一方の `entity_type` は `requirement` とします。例えばソフトウェア要求がシステム要求から導出された場合、前者を `source`、後者を `target` とし `type: derived-from` とします。受入条件と要求の対応は受入条件の `requirement_ids` を正とします。仕様書やベースラインのリストは収録・版固定を表し、トレーサビリティ関係とは役割が異なります。

ベースラインの `requirements` は要求IDとその版の組であり、`approved_by` と `approved_at` はベースラインの承認を記録します。過去の版はGit履歴等で取得可能に保ちます。外部領域のテスト・設計・根拠等も、それぞれの正本に付与したIDで参照します。

## 入力例

`design-model/01-product/requirement/REQ-SW-001.yaml`:

```yaml
# yaml-language-server: $schema=../../../schemas/design-model/01-product/requirement.schema.yaml
id: REQ-SW-001
name: 注文履歴の表示
status: draft
owner: product-owner
version: "1.0"
created_at: "2026-01-01T00:00:00Z"
updated_at: "2026-01-01T00:00:00Z"
statement: 利用者は自身の注文履歴を表示できる。
level: software
type: functional
priority: high
verification_methods:
  - test
```

上記のモデルは独立してスキーマ検証できますが、要求と受入条件などの参照整合性は別途確認してください。

## 検証

スキーマには相対 `$ref` が含まれます。検証処理はYAMLとして各スキーマを読み込み、スキーマ自身のファイルURIを基準に参照を解決してください。JSON Schema Draft 2020-12と `unevaluatedProperties` に対応した実装を使用し、日時の `format` 検証を有効にします。スキーマとモデルの対応は上記の対象名で決定します。例のエディター用コメントは対応を明示する補助で、検証ツールの設定に代わるものではありません。

スキーマのテストはリポジトリルートで次のように実行できます。Python 3.9以上、PyYAML、`jsonschema[format]` 4.18以上（依存するreferencingと日時形式の検証ライブラリを含む）が必要です。

```text
python -m unittest discover -s tests -p "test_product_schemas.py"
```

日時形式の検証ライブラリがない場合、日時形式のテストはスキップされます。スキップがないことを確認してください。

JSON Schemaによる形式検証のほか、全ファイルにわたるIDの一意性、ファイル名とIDの一致、参照先の存在と型、要求と関係の整合性、導出の循環、日時の前後関係、ベースライン中のID重複・指定版の存在、受入条件の十分性は別の検証が必要です。これらの横断検証やMarkdown生成の仕組みは、現在このスキーマ群には含まれていません。
