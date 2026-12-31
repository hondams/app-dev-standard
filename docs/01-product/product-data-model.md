# 製品・要求データモデル

## 1. 目的と位置づけ

この文書は、製品・要求領域で扱う情報要素と、それらの関係を説明します。ここでいうデータモデルは、業務データベースの物理スキーマではなく、製品の意図から要求、利用シナリオ、受入条件、要求の追跡情報までを管理する設計情報のモデルです。

各情報要素の機械可読な構造と制約は [`schemas/design-model/01-product/`](../../schemas/design-model/01-product/README.md) のJSON Schemaで定義します。実際の情報の正本は `design-model/01-product/<対象名>/<ID>.yaml` に置きます。この文書はモデルの読み方を説明するもので、YAMLの正本を置き換えません。また、スキーマが定義されていることは、当該モデルのインスタンスがすでに登録されていることを意味しません。

## 2. 全体像

```mermaid
flowchart TD
    Vision[製品ビジョン]
    Stakeholder[ステークホルダー]
    Need[ニーズ]
    Assumption[前提]
    Constraint[制約]
    Process[業務プロセス]
    Rule[業務ルール]
    Story[ユーザーストーリー]
    UseCase[ユースケース]
    Requirement[要求]
    Criterion[受入条件]
    Relationship[要求関係]
    Specification[要求仕様書]
    Baseline[要求ベースライン]

    Vision -->|stakeholder_ids| Stakeholder
    Need -->|stakeholder_ids| Stakeholder
    Process -->|responsible_stakeholder_ids| Stakeholder
    Process -->|business_rule_ids| Rule
    Process -->|requirement_ids| Requirement
    Rule -->|requirement_ids| Requirement
    Story -->|actor_id| Stakeholder
    Story -->|requirement_ids| Requirement
    Story -->|acceptance_criterion_ids| Criterion
    UseCase -->|actor_ids| Stakeholder
    UseCase -->|requirement_ids| Requirement
    Criterion -->|requirement_ids| Requirement
    Relationship -->|source / target（少なくとも一方）| Requirement
    Specification -->|requirement_ids| Requirement
    Baseline -->|requirements: ID + version| Requirement
```

図は代表的な参照先を示します。すべての参照を必須にするものではなく、スキーマ上の `*_ids` などはIDの形式を検証しますが、参照先の存在や参照先の種別までを単体で保証しません。横断的な参照整合性は別途検証が必要です。

## 3. 共通構造

各モデルは共通メタデータを持ちます。

| 項目 | 意味 |
| --- | --- |
| `id` | 情報要素の安定した識別子。英大文字・数字をハイフンで区切り、全領域で一意にする |
| `name` | 人が識別するための名前 |
| `status` | `draft`、`in-review`、`approved`、`active`、`deprecated`、`superseded`、`archived` のいずれか |
| `owner` | 責任者または責任を持つ役割 |
| `version` | 情報要素の版を表す文字列 |
| `created_at` / `updated_at` | タイムゾーン付きRFC 3339日時 |
| `description` | 任意の補足説明 |

IDはファイル名にも使用し、ファイルを移動・改名しても識別子を変えません。モデル間の参照では、参照先の内容を複製せずIDを記録します。

## 4. モデルの分類

### 4.1 製品の意図と関係者

| モデル | 主な情報 | 主な参照 |
| --- | --- | --- |
| `product-vision` | 目的、対象利用者、解決する問題、提供価値、対象範囲、成功指標 | 任意の `stakeholder_ids` |
| `stakeholder` | 人・組織・役割・グループの種別、役割、責任、関心、懸念、権限、連絡先参照 | 他モデルからIDで参照される |
| `need` | 業務またはステークホルダーのニーズ、期待する結果、優先度、根拠 | `need_type: stakeholder` の場合は1件以上の `stakeholder_ids` が必須 |

製品ビジョンの `scope` は `in_scope` と `out_of_scope` に分かれ、成功指標は名前・目標・測定方法を持ちます。ニーズは要求そのものと区別して、期待する成果や背景を表します。

### 4.2 業務と利用シナリオ

| モデル | 主な情報 | 主な参照 |
| --- | --- | --- |
| `business-process` | 開始条件、終了条件、順序付きの活動 | 活動ごとの責任ステークホルダー、業務ルール、要求 |
| `business-rule` | 業務上の規則、適用条件、分類、根拠 | 根拠、関連要求 |
| `use-case` | アクター、事前条件、トリガー、主フロー、代替・例外フロー、事後条件 | アクター、要求 |
| `user-story` | アクター、達成したい目的、得られる価値 | アクター、要求、受入条件 |

業務プロセスの `activities` とユースケースの `main_flow`、各代替・例外フローの `steps` は配列の記載順を順序として扱います。業務プロセスの配列は並列・分岐を厳密に表すグラフではありません。複雑な分岐や例外はユースケースのフローで説明します。

ユーザーストーリーは利用者の目的と価値を簡潔に表すものであり、要求とは別の情報要素です。両者を使う場合はそれぞれのIDで対応付けます。

### 4.3 要求と受入

| モデル | 主な情報 | 主な参照 |
| --- | --- | --- |
| `requirement` | 要求文、抽象度、種別、優先度、根拠、関係者、検証方法 | `source_ids`、`stakeholder_ids` |
| `acceptance-criterion` | 要求の受入条件、適用条件、検証方法、任意の定量測定 | 必須の `requirement_ids` |

要求の `level`（`business`、`stakeholder`、`system`、`system-element`、`software`、`component`）と `type`（`functional`、`security`、`performance` など）は独立した分類です。例えばソフトウェアのセキュリティ要求は `level: software`、`type: security` とします。

受入条件は、それが満たすべき要求を `requirement_ids` で参照します。定量条件を表す場合、`measurement` に指標、演算子、数値、単位、測定条件を記録できます。演算子 `le` は以下、`ge` は以上を表します。要求との対応の正本は受入条件側の `requirement_ids` です。

### 4.4 分析上の前提と制約

| モデル | 主な情報 | 主な参照 |
| --- | --- | --- |
| `assumption` | 分析で置く前提、根拠、任意の確認方法 | 根拠、影響を受ける情報要素 |
| `constraint` | 制約内容、適用範囲、分類、根拠 | 根拠、影響を受ける情報要素 |

前提は未確認または確認を要する想定、制約は設計や要求が従うべき条件として区別します。両者のID参照の存在や対象種別は、スキーマだけでは検証されません。

### 4.5 要求の管理・追跡

| モデル | 主な情報 | 役割 |
| --- | --- | --- |
| `requirement-relationship` | `source`、`target`、関係種別、根拠、証拠 | 導出・分解・実現・検証など、方向や根拠を持つ関係を表す |
| `requirement-specification` | 仕様書の種別、範囲、章立て、収録要求 | 要求を仕様書単位にまとめる |
| `requirement-baseline` | 要求IDと版の組、承認者、承認日時 | 承認時点での要求集合を固定する |

要求関係の方向は `source` から `target` です。関係種別には `derived-from`、`decomposed-from`、`realized-by`、`verified-by`、`depends-on` などがあります。例えば、ソフトウェア要求がシステム要求から導出された関係は、導出されたソフトウェア要求を `source`、元のシステム要求を `target` とし、`type: derived-from` とします。両端の少なくとも一方は要求でなければなりません。

単純な関連は各モデルの `*_ids` で表し、方向や関係の種類、根拠が必要なものには `requirement-relationship` を使います。同じ関係を両方に重複して記録しません。仕様書の収録リストやベースラインの要求リストは、関係の意味付けではなく収録・版固定を表します。

ベースラインの `requirements` は要求IDとその版の組です。承認者と承認日時はベースラインの承認情報を表し、要求個別の承認状態とは別です。過去の版はGit履歴等から取得できるように保ちます。

## 5. スキーマ検証の範囲

各モデルの必須項目、値の型、列挙値、配列要素、未定義プロパティの禁止などは、対応するJSON Schemaで検証します。一方、次の横断的な検証はスキーマ単体では行いません。

- IDの全体一意性、ファイル名と `id` の一致
- ID参照先の存在と参照先モデルの種別
- 要求関係の整合性や導出関係の循環
- 日時の前後関係
- ベースラインのID重複や指定された要求版の存在
- 受入条件が要求を十分に検証できること

したがって、スキーマ適合は個々のYAML構造の妥当性を示しますが、モデル群全体の意味的整合性を保証するものではありません。検証手順と配置・命名の詳細は[製品・要求モデルのスキーマREADME](../../schemas/design-model/01-product/README.md)を参照してください。
