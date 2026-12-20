# **ISO/IEC/IEEE 12207 Information Element 実践ガイドライン**

対象規格：ISO/IEC/IEEE 12207:2026 / ISO/IEC/IEEE 15289:2019 / 関連するシステム・ソフトウェアエンジニアリング標準

## **1. このガイドラインの目的**

本ガイドラインの目的は、ISO/IEC/IEEE 12207で定義されるソフトウェアライフサイクルプロセスを、**Information Element（情報要素）を中心とした体系的な情報管理基盤として実現すること**です。

単に開発ドキュメントを作成するためのガイドラインではありません。

以下を一貫して管理できる仕組みを目指します。

1. ソフトウェアライフサイクルで必要となる情報の特定
2. 情報要素の体系化・分類・識別
3. 情報要素の定義と構造化
4. 情報要素間の関係・依存関係の管理
5. 情報要素の生成・レビュー・承認
6. 情報要素のバージョン・変更・構成管理
7. プロセスと情報要素のトレーサビリティ
8. 情報要素の再利用・派生・統合
9. AIによる情報要素の生成・分析・検証
10. 開発から運用・保守・廃棄までの情報の継続的な維持

最終的には、要求、アーキテクチャ、設計、実装、テスト、リリース、運用などを、個別の文書ではなく、相互に関連付けられた情報資産として管理します。

## **2. 最初に押さえるべき規格上の位置付け**

重要：2026年版を基準にする

2026年12月時点では、ISO/IEC/IEEE 12207の第2版である **ISO/IEC/IEEE 12207:2026** が発行されています。

| 規格                       | 位置付け                  |
| ------------------------ | --------------------- |
| ISO/IEC/IEEE 12207:2026  | ソフトウェアライフサイクルプロセス     |
| ISO/IEC/IEEE 15289:2019  | ライフサイクル情報項目の目的・内容     |
| ISO/IEC/IEEE 15288:2023  | システムライフサイクルプロセス       |
| ISO/IEC/IEEE 42010       | アーキテクチャ記述             |
| ISO/IEC/IEEE 29148       | 要求エンジニアリング            |
| ISO/IEC/IEEE 15288・12207 | システム・ソフトウェアのライフサイクル統合 |

特に重要なのは、12207と15289の役割の違いです。

- **12207：何のプロセスを実施し、どのような成果を達成するか**
- **15289：そのプロセスを支援する情報項目に、どのような目的・内容を持たせるか**

12207は、情報項目の名称、形式、明示的な内容、記録媒体を網羅的に規定する規格ではありません。情報項目の具体的な内容については15289が重要な補完規格になります。

[image](https://www.google.com/s2/favicons?domain=https://www.iso.org\&sz=32)

Software life cycle processes+2



したがって、Information Elementを体系化する場合は、12207だけを参照するのでは不十分です。

**12207をライフサイクルプロセスの基盤、15289を情報項目設計の基盤として組み合わせる**ことを推奨します。

## **3. 2026年版で特に重要な変更と構成**

今回の調査では、2017年版を前提にした古い情報だけを使用しないことが重要です。

2026年版は2017年版を置き換える技術改訂版です。主な変更には、技術プロセスの更新、リスク管理・構成管理の改善、アジャイルや反復・再帰の説明拡充、Model-Based Systems and Software Engineering（MBSSE）の改訂などがあります。

[image](https://www.google.com/s2/favicons?domain=https://www.iso.org\&sz=32)

Software life cycle processes+2



### **3.1 情報要素設計に関係する主要プロセス**

2026年版の目次から、情報要素体系に関係するプロセスを整理すると、次のようになります。

| プロセス群 | プロセス          | 情報要素への影響    |
| ----- | ------------- | ----------- |
| 組織支援  | ライフサイクルモデル管理  | 情報管理方式・標準   |
| 組織支援  | 品質管理          | 品質基準・品質評価   |
| 組織支援  | ナレッジ管理        | 知識資産・再利用    |
| 技術管理  | プロジェクト計画      | 計画・スケジュール   |
| 技術管理  | プロジェクト評価・制御   | 進捗・評価・是正    |
| 技術管理  | 意思決定管理        | 意思決定・根拠     |
| 技術管理  | リスク管理         | リスク・対応      |
| 技術管理  | 構成管理          | 構成・ベースライン   |
| 技術管理  | 情報管理          | 情報のライフサイクル  |
| 技術管理  | 測定            | 測定項目・測定結果   |
| 技術管理  | 品質保証          | 適合性・監査・証拠   |
| 技術    | ビジネス／ミッション分析  | ビジネス要求・目的   |
| 技術    | ステークホルダー要求定義  | ステークホルダー要求  |
| 技術    | システム要求定義      | システム要求      |
| 技術    | システムアーキテクチャ定義 | アーキテクチャ     |
| 技術    | 設計定義          | 設計情報        |
| 技術    | システム分析        | 分析結果・トレードオフ |
| 技術    | 実装            | ソースコード・実装情報 |
| 技術    | 統合            | 統合情報        |
| 技術    | 検証            | 検証結果・証拠     |
| 技術    | 移行            | 移行計画・記録     |
| 技術    | 妥当性確認         | 妥当性確認結果     |
| 技術    | 運用            | 運用情報        |
| 技術    | 保守            | 保守情報        |
| 技術    | 廃棄            | 廃棄・移行・保存情報  |

この構成は2026年版のClause 6のプロセス体系に対応しています。

[image](https://www.google.com/s2/favicons?domain=https://assets.vde-verlag.de\&sz=32)

assets.vde-verlag.de



### **3.2 Annex Bを必ず確認する**

2026年版には、次の附属書があります。

- Annex A：Tailoring process（規範的）
- Annex B：Examples of process information items（参考）
- Annex C：Process reference model for assessment purposes（参考）
- Annex D：Model-based systems and software engineering（参考）
- Annex E：Assurance and assurance cases（参考）

特にAnnex Bは、今回のInformation Element体系を構築する際の重要な出発点です。

ただし、Annex Bの例示をそのまま完全な情報要素カタログと見なしてはいけません。プロジェクトの目的、対象システム、ライフサイクルモデルに応じて情報要素を定義・細分化・統合する必要があります。

[image](https://www.google.com/s2/favicons?domain=https://assets.vde-verlag.de\&sz=32)

assets.vde-verlag.de



## **4. Information ItemとInformation Elementの概念整理**

ここは、本ガイドラインの最も重要な設計部分です。

ISO規格のInformation Itemと、独自に定義するInformation Elementを混同しないようにします。

### **4.1 用語の定義**

| 用語                   | 意味               | 例                                   |
| -------------------- | ---------------- | ----------------------------------- |
| Information          | 情報全般             | システムに関する情報                          |
| Information Item     | 特定の目的を持つ情報のまとまり  | Software Requirements Specification |
| Information Element  | 情報を構成する個々の管理単位   | 機能要求、API定義、データ項目                    |
| Information Record   | 情報や活動を記録した記録     | レビュー記録、承認記録                         |
| Information Artifact | 情報を表現・保持する成果物    | Markdown、YAML、JSON、モデル              |
| Document             | 情報を文書形式で表現したもの   | 要求仕様書、設計書                           |
| Model                | 情報間の構造や関係を表現するもの | UML、SysML、ERモデル                     |
| Repository           | 情報を保管・管理する場所     | Git、情報管理基盤                          |

これらは相互に関連しますが、同一概念ではありません。

例えば、要求仕様書というInformation Itemには、多数のRequirement Information Elementが含まれます。

また、その要求情報はMarkdown文書、YAMLファイル、データベースなど複数のArtifactによって表現できます。

### **4.2 推奨する概念階層**

**Information Domain**

Requirements / Architecture / Design / Implementation / Test ...

**Information Item Type**

Specification / Plan / Description / Report / Record ...

**Information Item**

Software Requirements Specification

**Information Elements**

REQ-001 / REQ-002 / REQ-003 / ...

**Information Artifacts / Records**

YAML / Markdown / JSON / Model / Evidence / History

これは12207が規定する公式の階層構造ではありません。12207・15289の考え方を基礎に、情報を機械可読・追跡可能にするための推奨管理モデルです。

### **4.3 特に重要な設計原則**

次の3つは独立して管理します。

1. **Information Item Type**：情報の種類・目的
2. **Information Item**：管理対象となる情報のまとまり
3. **Information Element**：個別に識別・追跡・変更できる情報単位

例えば、API仕様書はInformation Itemであり、その中にAPI Endpoint、HTTP Method、Request Schema、Response Schema、Error DefinitionなどのInformation Elementを持たせます。

ただし、API仕様書の全項目を必ず個別の管理単位にする必要はありません。独立した変更、追跡、再利用、承認、検証が必要なものをElementとして切り出します。

## **5. ISO/IEC/IEEE 15289との統合**

### **5.1 15289が定義する情報項目の種類**

ISO/IEC/IEEE 15289:2019では、情報項目の内容を、汎用的な文書タイプと個別の目的に基づいて整理しています。

代表的な汎用タイプは次の7種類です。

| Type          | 日本語   | 目的               | 代表例                                 |
| ------------- | ----- | ---------------- | ----------------------------------- |
| Description   | 記述    | 対象・状態・構造を説明する    | Architecture Description            |
| Plan          | 計画    | 実施する活動を計画する      | Project Plan                        |
| Policy        | 方針    | 組織やプロジェクトの原則を定める | Quality Policy                      |
| Procedure     | 手順    | 作業の実施方法を定める      | Review Procedure                    |
| Report        | 報告    | 活動・結果・評価を報告する    | Test Report                         |
| Request       | 要求・依頼 | 変更や対応を依頼する       | Change Request                      |
| Specification | 仕様    | 要求事項・条件・特性を規定する  | Software Requirements Specification |

これに加えて、Record（記録）を管理対象として扱います。

注意すべきなのは、これらがInformation Elementの分類そのものではないことです。

例えば、Specificationという文書タイプの中に、要求、制約、インターフェース定義など複数のInformation Elementが含まれます。

また、同じInformation Elementを複数のInformation ItemやArtifactから参照することも可能です。

15289:2019は、情報項目を個別の文書として表現することを前提とせず、複数項目の統合、分割、リポジトリ内での非公開管理も認める考え方を示しています。

[image](https://www.google.com/s2/favicons?domain=https://www.iso.org\&sz=32)

ISO+1



### **5.2 15289の改訂動向**

改訂作業中

2026年12月20日時点では、ISO/IEC/IEEE 15289:2019が現行の発行済み規格であり、第5版のDIS 15289が審議中です。

新しいDISは2026年10月に登録され、12月11日に投票が開始されています。

また、新しいDISでは12207:2017および15288:2015との対応を前提にした記述が確認できます。2026年版12207との整合性については、正式発行版を確認する必要があります。

[image](https://www.google.com/s2/favicons?domain=https://www.iso.org\&sz=32)

ISO+1



したがって、実装では次のように管理することを推奨します。

- 現行の情報項目定義：15289:2019を基準とする。
- ライフサイクルプロセス：12207:2026を基準とする。
- 新しい15289：DIS段階の変更点を調査対象として管理する。
- 規格間の対応関係：Standard Referenceとしてバージョン管理する。

### **5.3 情報項目とプロセスの対応関係**

次のような対応表を作成します。

| 12207のプロセス               | Information Itemの例                   | 主なInformation Element                |
| ------------------------ | ------------------------------------ | ------------------------------------ |
| Project Planning         | Project Plan                         | 目標、範囲、体制、日程                          |
| Decision Management      | Decision Record                      | 選択肢、評価、決定理由                          |
| Risk Management          | Risk Management Plan / Risk Register | リスク、影響、対応                            |
| Configuration Management | Configuration Management Plan        | 構成項目、ベースライン                          |
| Information Management   | Information Management Plan          | 情報分類、保管、アクセス                         |
| Requirements Definition  | Requirements Specification           | 要求、制約、受入条件                           |
| Architecture Definition  | Architecture Description             | Viewpoint、View、Architecture Decision |
| Design Definition        | Design Specification                 | Component、Interface、Behavior         |
| Implementation           | Implementation Records               | Source、Module、Build                  |
| Verification             | Verification Plan / Report           | 検証条件、結果、証拠                           |
| Validation               | Validation Plan / Report             | 利用目的、妥当性確認結果                         |
| Operation                | Operation Documentation              | 運用手順、監視、障害対応                         |
| Maintenance              | Maintenance Records                  | 変更、修正、影響分析                           |
| Disposal                 | Disposal Plan / Report               | 移行、廃棄、保存、終了                          |

これは12207の公式な完全対応表ではなく、実務で利用するための統合モデルです。

特に、Information Itemを作成しただけではプロセスの実施を証明できません。レビュー結果、承認記録、検証証拠などを関連付ける必要があります。

## **6. Information Elementの分類体系**

情報要素を適切に使いこなすには、複数の分類軸を組み合わせる必要があります。

単一の分類項目だけで管理すると、要求、設計、テスト、運用など異なる性質の情報が混在します。

### **6.1 推奨する分類軸**

| 分類軸                   | 目的          | 例                       |
| --------------------- | ----------- | ----------------------- |
| Domain                | 情報の対象領域     | Requirements            |
| Information Type      | 情報の種類       | Requirement             |
| Information Item Type | 文書・情報の目的    | Specification           |
| Lifecycle Stage       | ライフサイクル上の位置 | Development             |
| Process               | 関連プロセス      | Requirements Definition |
| Abstraction Level     | 抽象度         | System / Component      |
| Information Nature    | 情報の性質       | Fact / Derived          |
| Ownership             | 管理責任        | System Architect        |
| Status                | 情報の状態       | APPROVED                |
| Criticality           | 重要度         | High                    |
| Confidentiality       | 機密性         | Confidential            |

これらを分離することが重要です。

例えば、RequirementというInformation Typeは、SpecificationというInformation Item Typeに属するとは限りません。要求は要求管理ツール上の独立した情報要素として管理することもできます。

### **6.2 推奨するInformation Domain**

以下のドメイン構成を推奨します。

| Domain ID | Domain         | 管理対象               |
| --------- | -------------- | ------------------ |
| GOV       | Governance     | ガバナンス、標準、方針        |
| OVR       | Overview       | システム概要、目的、範囲       |
| BUS       | Business       | ビジネス要求、業務、ルール      |
| REQ       | Requirements   | 要求、制約、受入条件         |
| ARC       | Architecture   | アーキテクチャ、構造、意思決定    |
| DES       | Design         | 詳細設計、振る舞い、インターフェース |
| IMP       | Implementation | 実装、ソース、モジュール       |
| TST       | Test           | テスト、検証、妥当性確認       |
| REL       | Release        | リリース、パッケージ、変更      |
| DEP       | Deployment     | 配置、環境、移行           |
| OPS       | Operations     | 運用、監視、障害対応         |
| MNT       | Maintenance    | 保守、修正、改善           |
| SEC       | Security       | セキュリティ、脅威、対策       |
| RSK       | Risk           | リスク、対応、残存リスク       |
| QUA       | Quality        | 品質基準、評価、保証         |
| PRJ       | Project        | 計画、進捗、資源、管理        |
| DAT       | Data           | データ定義、データモデル、データ品質 |
| INT       | Integration    | 外部連携、統合、依存関係       |
| KNO       | Knowledge      | 知識、再利用資産、教訓        |
| DIS       | Disposal       | 廃棄、移行、保存、終了        |

この分類は12207の公式ドメイン一覧ではなく、12207のプロセスを横断して情報資産を管理するための独自分類です。

### **6.3 Information Typeの具体例**

各Domainの中で、さらにInformation Typeを定義します。

| Domain         | Information Type           | 内容         |
| -------------- | -------------------------- | ---------- |
| Overview       | System Overview            | システム概要     |
| Overview       | System Scope               | システム範囲     |
| Requirements   | Stakeholder Requirement    | ステークホルダー要求 |
| Requirements   | System Requirement         | システム要求     |
| Requirements   | Software Requirement       | ソフトウェア要求   |
| Requirements   | Functional Requirement     | 機能要求       |
| Requirements   | Non-functional Requirement | 非機能要求      |
| Requirements   | Constraint                 | 制約         |
| Requirements   | Use Case                   | ユースケース     |
| Requirements   | Business Rule              | ビジネスルール    |
| Architecture   | Architecture               | アーキテクチャ定義  |
| Architecture   | Architecture View          | アーキテクチャビュー |
| Architecture   | Architecture Decision      | アーキテクチャ決定  |
| Design         | Component                  | コンポーネント    |
| Design         | Interface                  | インターフェース   |
| Design         | Behavior                   | 振る舞い       |
| Design         | Sequence                   | シーケンス      |
| Design         | State Machine              | 状態機械       |
| Design         | Data Model                 | データモデル     |
| Implementation | Module                     | モジュール      |
| Implementation | Class                      | クラス        |
| Implementation | Method                     | メソッド       |
| Implementation | Source Code                | ソースコード     |
| Test           | Test Case                  | テストケース     |
| Test           | Test Procedure             | テスト手順      |
| Test           | Test Result                | テスト結果      |
| Test           | Verification Evidence      | 検証証拠       |
| Test           | Validation Evidence        | 妥当性確認証拠    |
| Release        | Release                    | リリース       |
| Deployment     | Deployment Configuration   | 配置設定       |
| Operations     | Operational Procedure      | 運用手順       |
| Maintenance    | Change Request             | 変更要求       |
| Security       | Threat                     | 脅威         |
| Security       | Security Control           | セキュリティ対策   |
| Risk           | Risk                       | リスク        |
| Quality        | Quality Attribute          | 品質特性       |
| Data           | Data Entity                | データエンティティ  |
| Data           | Data Element               | データ項目      |

この表は基本カタログです。実際には、対象システムに必要な情報だけを採用し、独立して管理する価値のある情報を追加します。

## **7. Information Elementの基本メタデータ**

Information Elementを管理するためのデータモデルを定義します。

ここでは、個々のInformation Elementを識別・追跡するための共通属性と、Information Typeごとの固有属性を分離します。

### **7.1 共通属性**

| 属性               | 必須   | 内容               |
| ---------------- | ---- | ---------------- |
| id               | 必須   | 一意な識別子           |
| type             | 必須   | Information Type |
| domain           | 必須   | Domain           |
| title            | 必須   | 名称               |
| description      | 必須   | 説明               |
| statement        | 条件付き | 情報の本体・定義         |
| status           | 必須   | 管理状態             |
| version          | 必須   | バージョン            |
| owner            | 必須   | 管理責任者            |
| source           | 必須   | 情報源              |
| provenance       | 必須   | 生成・導出の経緯         |
| evidence         | 条件付き | 根拠・証拠            |
| confidence       | 条件付き | 信頼度              |
| created_at       | 必須   | 作成日時             |
| updated_at       | 必須   | 更新日時             |
| approved_at      | 条件付き | 承認日時             |
| applicable_scope | 必須   | 適用範囲             |
| classification   | 必須   | 情報分類             |
| relations        | 必須   | 関連情報要素           |

`statement`はすべての情報要素に共通する必須項目ではありません。例えば、画像、モデル、データセットなどは、それぞれのTypeに適した本体情報を持たせます。

### **7.2 情報の性質を区別する**

これは非常に重要です。

| Nature           | 意味               | 例             |
| ---------------- | ---------------- | ------------- |
| FACT             | 事実として確認された情報     | 承認済み要求        |
| DERIVED          | 既存情報から導出された情報    | 要求から導出した設計項目  |
| SEMANTIC_DERIVED | 意味的・論理的な分析に基づく情報 | AIによる業務ルールの推定 |
| PROPOSED         | 提案段階の情報          | AIによる要求案      |
| OBSERVED         | 観測・測定された情報       | 実行ログ、性能測定値    |

特に、FACTとDERIVEDとSEMANTIC_DERIVEDを混在させてはいけません。

例えば、AIがソースコードから推測した業務ルールを、確定済みのBusiness Ruleとして登録するのは不適切です。

AIが導出した情報には、必ず以下を保持します。

- 入力となった情報要素
- 導出方法
- 導出に使用したルール
- 使用したAI・ツールのバージョン
- 実行日時
- 信頼度
- 人間による確認状態

### **7.3 IDの設計**

識別子は、情報の意味や内容が変更されても維持できるものにします。

例：

```
OVR-SYS-000001
REQ-F-000001
REQ-NF-000001
REQ-C-000001
ARC-AD-000001
DES-API-000001
DES-DATA-000001
IMP-MOD-000001
TST-CASE-000001
TST-RESULT-000001
REL-000001
DEP-000001
OPS-PROC-000001
RSK-000001
ADR-000001
```

推奨ルールは以下です。

1. IDは一度発行したら再利用しない。
2. 内容を変更してもIDは維持する。
3. 削除したIDを別の情報に使用しない。
4. IDと名称を分離する。
5. IDとバージョンを分離する。
6. 分割・統合・派生時は元情報との関係を記録する。

## **8. Information Element間の関係モデル**

Information Elementを単なる一覧として管理してはいけません。

情報要素間の関係こそが、ライフサイクル情報を有効活用するための中心的な仕組みです。

### **8.1 基本的な関係**

| Relationship    | 意味      | 例                   |
| --------------- | ------- | ------------------- |
| derives_from    | ～から導出   | 要求から設計              |
| satisfies       | ～を満たす   | 設計が要求を満たす           |
| refines         | ～を詳細化   | システム要求をソフトウェア要求に詳細化 |
| decomposes_into | ～に分解    | システムをサブシステムに分解      |
| depends_on      | ～に依存    | モジュール間依存            |
| realizes        | ～を実現    | コンポーネントが設計を実現       |
| implements      | ～を実装    | クラスが設計要素を実装         |
| verifies        | ～を検証    | テストケースが要求を検証        |
| validates       | ～を妥当性確認 | 評価結果が利用目的を確認        |
| constrains      | ～を制約    | 制約が設計を制限            |
| mitigates       | ～を軽減    | 対策がリスクを軽減           |
| supersedes      | ～を置き換え  | 新要求が旧要求を置換          |
| duplicates      | ～と重複    | 重複要求                |
| conflicts_with  | ～と競合    | 要求間の矛盾              |
| references      | ～を参照    | 設計が外部仕様を参照          |
| approves        | ～を承認    | 承認記録と対象情報           |
| produces        | ～を生成    | プロセスが成果物を生成         |

関係は、単なる文字列ではなく独立した管理対象にすることを推奨します。

関係自体にも、次の属性を持たせます。

- Relationship ID
- Source Element ID
- Target Element ID
- Relationship Type
- Direction
- Rationale
- Evidence
- Status
- Validity Period
- Created By
- Created At

### **8.2 ライフサイクル全体のトレーサビリティ**

## **Information Traceability Graph**

**Business Objective**

**Stakeholder Requirement**

**System / Software Requirement**

**Architecture / Design**

**Implementation**

**Test / Verification / Validation**

**Release / Deployment**

**Operation / Maintenance / Disposal**

概念的な追跡経路。実際の関係は多対多であり、逆方向の影響分析も可能にする。

このグラフを管理することで、次の分析が可能になります。

- 要求から実装までの追跡
- 実装から要求への逆引き
- 未実装要求の検出
- 未検証要求の検出
- 要求変更の影響分析
- 設計変更によるテスト影響分析
- リスクと対策の対応状況確認
- リリース対象と構成項目の追跡
- 運用障害と設計・要求の関連分析

### **8.3 トレーサビリティの検査ルール**

例えば、次のようなルールを定義します。

| 検査対象           | 検査内容               |
| -------------- | ------------------ |
| Requirement    | 根拠または出所が存在する       |
| Requirement    | 上位要求との関係が明確        |
| Requirement    | 必要な設計要素と関連付けられている  |
| Design         | 関連する要求が存在する        |
| Implementation | 関連する設計要素が存在する      |
| Test Case      | 検証対象が明確            |
| Test Result    | 実行したTest Caseが存在する |
| Release        | 対象となる構成項目が特定されている  |
| Change Request | 影響を受ける要素が特定されている   |
| Risk           | 対応策または受容判断が存在する    |

ただし、すべてのInformation Elementに全種類の関係を要求してはいけません。Typeごとに適切な必須関係を定義します。

## **9. Information Elementのライフサイクル管理**

Information Elementは作成して終わりではありません。

作成から廃止までの状態を明確に管理します。

### **9.1 推奨ステータス**

| Status      | 意味        |
| ----------- | --------- |
| DRAFT       | 作成中       |
| PROPOSED    | 提案済み      |
| IN_REVIEW   | レビュー中     |
| APPROVED    | 承認済み      |
| BASELINED   | ベースライン確定  |
| IN_PROGRESS | 実施・実装中    |
| VERIFIED    | 検証済み      |
| VALIDATED   | 妥当性確認済み   |
| RELEASED    | 公開・リリース済み |
| DEPRECATED  | 非推奨       |
| SUPERSEDED  | 後続情報に置換   |
| RETIRED     | 管理対象から終了  |

すべてのTypeがすべての状態を通る必要はありません。

また、状態と承認状態を分けることが重要です。

例えば、次のようにします。

```
status: APPROVED

approval:
  status: APPROVED
  actor_type: HUMAN
  actor_id: reviewer-001
  approved_at: "2026-12-20T08:00:00+09:00"
```

承認者、承認日時、承認対象バージョンを記録します。

### **9.2 バージョン管理**

Information Elementには、少なくとも次を持たせます。

- Element Version
- Schema Version
- Definition Version
- Baseline ID
- Change History
- Previous Version
- Superseding Element
- Change Reason

特に、内容の変更と定義体系の変更を分けます。

例えば、要求の内容が変わった場合はElement Versionを更新します。一方、要求のYAML構造そのものが変わった場合はSchema Versionを更新します。

### **9.3 ベースライン管理**

以下のベースラインを分離することを推奨します。

| Baseline                | 内容           |
| ----------------------- | ------------ |
| Requirements Baseline   | 要求の確定状態      |
| Architecture Baseline   | アーキテクチャの確定状態 |
| Design Baseline         | 設計の確定状態      |
| Implementation Baseline | 実装構成の確定状態    |
| Test Baseline           | テスト仕様の確定状態   |
| Release Baseline        | リリース対象の確定状態  |
| Product Baseline        | 製品全体の確定状態    |

ベースラインは単なるファイルのコピーではなく、対象ElementのID・バージョン・関係・構成を特定できる状態として管理します。

## **10. Information Elementの品質管理**

情報要素は、存在しているだけでは価値がありません。

品質を検査できる仕組みを設計します。

### **10.1 共通品質特性**

| 品質特性            | 確認内容             |
| --------------- | ---------------- |
| Completeness    | 必要な情報が揃っている      |
| Correctness     | 内容が正しい           |
| Consistency     | 他の情報と矛盾しない       |
| Unambiguity     | 意味が明確            |
| Traceability    | 根拠や関連先を追跡できる     |
| Verifiability   | 検証可能             |
| Validity        | 適用範囲において有効       |
| Timeliness      | 最新状態に維持されている     |
| Uniqueness      | 重複が適切に管理されている    |
| Integrity       | 不正な変更や欠損が防止されている |
| Accessibility   | 権限を持つ利用者が参照できる   |
| Maintainability | 継続的に更新できる        |

これらは、12207の規定項目をそのまま転記したものではなく、情報品質を評価するための実務上の品質モデルです。

### **10.2 Type別の品質ルール**

例えば、Requirementには以下を要求します。

- 一意のIDがある。
- 要求の出所が明確。
- 要求内容が明確。
- 一つの要求として適切な粒度である。
- 実現可能性が確認されている。
- 検証方法が定義されている。
- 関連する上位要求が存在する場合、その関係が記録されている。
- 重複や矛盾が検査されている。

一方、Test Resultには以下を要求します。

- 実行対象のTest Caseが明確。
- テスト環境が記録されている。
- 実行日時が記録されている。
- 実際の結果が記録されている。
- 期待結果との比較ができる。
- 証拠が保存されている。
- 判定理由が明確。

### **10.3 品質検査の自動化**

品質検査を次の4段階に分けます。

1. 構造検査：JSON Schemaによる形式検証
2. 整合性検査：ID、参照先、関係の整合性検証
3. 意味検査：内容の矛盾、曖昧さ、重複などの検出
4. プロセス検査：レビュー、承認、検証などの実施状況確認

AIによる検査結果と、人間による承認結果は別々に管理します。

## **11. Information Elementの保存・管理アーキテクチャ**

Information Elementを長期的に活用するには、情報の正本と、表示・検索・分析用のデータを分離します。

### **11.1 推奨アーキテクチャ**

## **Information Management Architecture**

**Information Element Definition**

YAML / JSON / Markdown / Model

Single Source of Truth

**Validation & Governance**

JSON Schema / Rules / Approval / Quality Checks

**Traceability Graph**

Relationship / Dependency / Impact

**SQLite Index**

Search / Query / Reporting

**Information Services**

Search / Analysis / Traceability / Impact Analysis / Reporting

**Human / AI / Development Tools**

Authoring / Review / Planning / Implementation / Testing / Operations

### **11.2 正本管理**

推奨構成は以下です。

| データ                          | 推奨形式        | 役割           |
| ---------------------------- | ----------- | ------------ |
| Information Element          | YAML        | 情報要素の正本      |
| Information Schema           | JSON Schema | 構造・型・制約      |
| Information Type Definition  | YAML        | Typeの定義      |
| Relationship Definition      | YAML        | 関係の定義        |
| Process Mapping              | YAML        | 12207との対応    |
| Traceability                 | YAML        | 情報間の関係       |
| Human-readable Documentation | Markdown    | 人間向けの説明      |
| Search Index                 | SQLite      | 検索・集計        |
| History                      | Git         | 変更履歴         |
| Binary Evidence              | ファイル        | 画像、ログ、テスト証拠等 |

特に重要なのは、SQLiteを正本にしないことです。

YAMLをSingle Source of Truthとし、SQLiteはYAMLから再構築できる派生インデックスとして扱います。

これは、情報の可読性、Gitによる変更管理、差分確認、AIによる処理との相性が良い構成です。

### **11.3 推奨ディレクトリ構成**

```
information/
├── definitions/
│   ├── domains/
│   ├── information-types/
│   ├── information-item-types/
│   ├── relationships/
│   ├── statuses/
│   └── classification/
│
├── schemas/
│   ├── common/
│   ├── information-elements/
│   ├── information-items/
│   ├── relationships/
│   └── records/
│
├── elements/
│   ├── overview/
│   ├── business/
│   ├── requirements/
│   ├── architecture/
│   ├── design/
│   ├── implementation/
│   ├── test/
│   ├── release/
│   ├── deployment/
│   ├── operations/
│   ├── maintenance/
│   └── disposal/
│
├── items/
│   ├── policies/
│   ├── plans/
│   ├── procedures/
│   ├── specifications/
│   ├── descriptions/
│   ├── reports/
│   └── records/
│
├── relationships/
├── baselines/
├── evidence/
├── traceability/
├── standards/
│   ├── iso-iec-ieee-12207/
│   ├── iso-iec-ieee-15289/
│   └── mappings/
│
└── index/
    └── information.db
```

この構成では、Information Element、Information Item、定義体系、関係、証拠を別々に管理できます。

実際のディレクトリは、情報量やチーム構成に合わせて統合・分割して構いません。

## **12. 関連規格との連携**

12207を中心とするInformation Element体系は、ほかの規格と組み合わせることで、より実用的になります。

特に、次の規格との連携を推奨します。

### **12.1 優先して参照する規格**

| 規格                   | 主な役割           | Information Elementへの適用            |
| -------------------- | -------------- | ---------------------------------- |
| ISO/IEC/IEEE 15289   | 情報項目の内容        | Information Itemの定義                |
| ISO/IEC/IEEE 15288   | システムライフサイクル    | システム側の情報との統合                       |
| ISO/IEC/IEEE 29148   | 要求エンジニアリング     | 要求要素・要求属性                          |
| ISO/IEC/IEEE 42010   | アーキテクチャ記述      | Viewpoint、View、Stakeholder、Concern |
| ISO/IEC/IEEE 42020   | アーキテクチャプロセス    | アーキテクチャ活動                          |
| ISO/IEC/IEEE 24748-3 | 12207の適用ガイドライン | ライフサイクル適用                          |
| ISO/IEC/IEEE 24774   | プロセス記述         | プロセス情報の構造化                         |
| ISO/IEC/IEEE 29119   | ソフトウェアテスト      | テスト情報・証拠                           |
| ISO/IEC/IEEE 15939   | 測定プロセス         | 測定要素・指標                            |
| ISO/IEC/IEEE 16085   | リスク管理          | リスク要素・対応                           |
| ISO/IEC/IEEE 828     | 構成管理           | 構成要素・ベースライン                        |
| ISO/IEC/IEEE 26531   | コンテンツ管理        | 情報コンテンツの管理                         |
| ISO/IEC/IEEE 24641   | モデルベースエンジニアリング | モデル・ツール・情報連携                       |
| ISO/IEC 25010        | 品質モデル          | 品質特性の定義                            |
| ISO/IEC 25012        | データ品質モデル       | データ品質の定義                           |
| ISO/IEC 5338         | AIシステムライフサイクル  | AI関連プロセスとの連携                       |

これらの規格の多くは、12207:2026の参考文献にも登場しています。

[image](https://www.google.com/s2/favicons?domain=https://assets.vde-verlag.de\&sz=32)

assets.vde-verlag.de+1



### **12.2 特に重要な4つの連携**

**① ISO/IEC/IEEE 29148との連携**

Requirements Information Elementを定義する際の基盤です。

例えば次の情報を管理します。

- Requirement ID
- Requirement Type
- Requirement Statement
- Rationale
- Source
- Priority
- Verification Method
- Acceptance Criteria
- Traceability

要求品質とトレーサビリティを独立した仕組みとして実装します。

**② ISO/IEC/IEEE 42010との連携**

Architecture Information Elementを定義する際の基盤です。

例えば次の要素を管理します。

- Stakeholder
- Concern
- Viewpoint
- View
- Architecture Model
- Architecture Decision
- Architecture Rationale

Architecture Descriptionという文書だけを管理するのではなく、アーキテクチャを構成する個々の情報とその関係を管理します。

**③ ISO/IEC/IEEE 29119との連携**

Test Information Elementを定義する際の基盤です。

- Test Strategy
- Test Plan
- Test Specification
- Test Case
- Test Procedure
- Test Environment
- Test Result
- Test Evidence

要求とTest Case、Test Resultを追跡できるようにします。

**④ ISO/IEC/IEEE 26531との連携**

Information ItemやInformation Artifactの構成・再利用・コンテンツ管理を検討する際に利用します。

特に、情報要素を独立したコンテンツ単位として管理し、複数の文書や成果物で再利用する仕組みとの親和性があります。

## **13. Information Elementの実装例**

ここでは、実際の管理データの例を示します。

### **13.1 RequirementのYAML例**

```
id: REQ-F-000001

type: FunctionalRequirement
domain: Requirements

title: User Authentication

description: >
  The system shall authenticate users
  before granting access to protected functions.

nature: FACT

statement:
  text: >
    The system shall authenticate users
    using their registered credentials.

  rationale: >
    Prevent unauthorized access.

attributes:
  priority: HIGH
  verification_method: TEST
  acceptance_criteria:
    - Valid credentials are accepted.
    - Invalid credentials are rejected.

lifecycle:
  status: APPROVED
  version: "1.0"

ownership:
  owner: SystemRequirementsEngineer

source:
  - id: BUS-REQ-000001

provenance:
  origin: STAKEHOLDER_INPUT
  derivation_method: HUMAN_ANALYSIS

evidence: []

confidence:
  level: HIGH

relations:
  - type: derives_from
    target: BUS-REQ-000001

  - type: verified_by
    target: TST-CASE-000001

metadata:
  created_at: "2026-12-20T08:00:00+09:00"
  updated_at: "2026-12-20T08:00:00+09:00"
```

この例は独自の管理モデルであり、ISO規格がこのYAML形式を規定しているわけではありません。

実装時には、共通属性とType固有属性をJSON Schemaで定義します。

### **13.2 Information Element Type Definitionの例**

```
id: FunctionalRequirement

domain: Requirements

name: Functional Requirement

description: >
  A requirement describing a function
  or behavior that the system shall provide.

schema:
  extends: CommonInformationElement

  required:
    - statement
    - rationale
    - source
    - verification_method

  properties:
    statement:
      type: string

    rationale:
      type: string

    verification_method:
      enum:
        - TEST
        - ANALYSIS
        - INSPECTION
        - DEMONSTRATION

quality_rules:
  - REQUIREMENT-001
  - REQUIREMENT-002
  - REQUIREMENT-003
```

ここで、Information Type Definitionと個々のInformation Elementを分離している点が重要です。

Type Definitionを変更すれば、そのTypeに属する情報要素全体に適用するルールを更新できます。

### **13.3 Relationship Definitionの例**

```
id: derives_from

name: Derives From

source_types:
  - FunctionalRequirement
  - SoftwareRequirement

target_types:
  - StakeholderRequirement
  - BusinessRequirement

direction: DIRECTED

inverse: derives_into

description: >
  Indicates that an information element
  is derived from another information element.

validation:
  require_evidence: true
  allow_multiple_targets: true
```

このような定義によって、関係の整合性を自動検査できます。

## **14. 実際の運用プロセス**

Information Elementを導入する場合、次の順序で進めることを推奨します。

## **Information Management Workflow**

1. **1. Information Identification**

   必要な情報要素を特定する。

   入力：12207のプロセス、ステークホルダーのニーズ
2. **2. Information Classification**

   Domain、Type、Item Typeを決定する。
3. **3. Information Definition**

   属性、構造、識別子、品質基準を定義する。
4. **4. Information Creation**

   人間またはAIが情報を作成する。
5. **5. Information Validation**

   Schema、整合性、品質を検査する。
6. **6. Review and Approval**

   内容をレビューし、必要な承認を得る。
7. **7. Information Integration**

   関係、依存関係、トレーサビリティを構築する。
8. **8. Configuration Management**

   バージョン、変更履歴、ベースラインを管理する。
9. **9. Information Utilization**

   設計、実装、テスト、運用などで利用する。
10. **10. Information Maintenance**

    変更、再評価、更新、廃止を実施する。

### **14.1 AIを活用する場合の追加ルール**

AIが情報要素を作成する場合は、以下を必須とすることを推奨します。

| 項目                | 内容                |
| ----------------- | ----------------- |
| Generated By      | AI / Human / Tool |
| Agent Version     | エージェントのバージョン      |
| Prompt Version    | 使用したプロンプト         |
| Schema Version    | 使用したスキーマ          |
| Source Version    | 入力情報のバージョン        |
| Execution ID      | 実行識別子             |
| Derivation Method | 導出方法              |
| Evidence          | 根拠                |
| Confidence        | 信頼度               |
| Review Status     | 人間による確認状態         |

AIが生成したという理由だけで承認済みにしてはいけません。

特に、要求、設計、セキュリティ、リスク、品質など、重要な情報要素は、人間による確認と承認を管理します。

## **15. 導入時の優先順位**

最初からすべての情報要素を実装する必要はありません。

次の順序で構築することを推奨します。

| Phase | 対象      | 実施内容                                 |
| ----- | ------- | ------------------------------------ |
| 1     | 基礎定義    | Domain、Type、ID、共通属性                  |
| 2     | 情報構造    | Information Item、Element、Record      |
| 3     | Schema  | JSON Schema、Type Definition          |
| 4     | 関係      | Relationship Definition、Traceability |
| 5     | ライフサイクル | Status、Approval、Version              |
| 6     | 品質      | Quality Rules、Validation             |
| 7     | プロセス対応  | 12207 Process Mapping                |
| 8     | 成果物管理   | Artifact、Baseline、Evidence           |
| 9     | 検索・分析   | SQLite、検索、影響分析                       |
| 10    | AI連携    | 自動生成、分析、レビュー支援                       |

### **15.1 最初に実装すべきInformation Element**

最初は次の情報要素に絞るとよいでしょう。

1. System Overview
2. Business Requirement
3. Stakeholder Requirement
4. Functional Requirement
5. Non-functional Requirement
6. Constraint
7. Use Case
8. Business Rule
9. Architecture
10. Architecture Decision
11. Component
12. Interface
13. Data Model
14. API
15. Test Case
16. Test Result
17. Risk
18. Decision Record
19. Change Request
20. Release

これらを整備すると、要求から設計・実装・テスト・リリースまでの基本的な情報連携を構築できます。

## **16. 最終チェックリスト**

実際にInformation Element管理基盤を構築する際のチェックリストです。

**導入準備チェック**

0/24 完了

**規格との整合性**

12207:2026を基準にしている

15289:2019の情報項目定義を参照している

規格の要求事項と独自の拡張定義を区別している

**情報体系**

Information Domainを定義している

Information Typeを定義している

Information Item Typeを定義している

Information ItemとInformation Elementを区別している

RecordとEvidenceを管理している

**データモデル**

共通属性とType固有属性を分離している

FACT / DERIVED / SEMANTIC_DERIVEDを区別している

Evidence / Provenance / Confidenceを管理している

**関係管理**

Relationship Typeを定義している

多対多のトレーサビリティを実現している

変更時の影響分析ができる

**ライフサイクル**

StatusとApprovalを分離している

VersionとBaselineを管理している

**品質管理**

JSON Schemaによる検証ができる

Type別の品質ルールが定義されている

**構成管理**

変更履歴と根拠を追跡できる

**情報基盤**

YAMLを正本として管理している

SQLiteを再構築可能な派生データとしている

**AI連携**

AI生成情報の出所と実行条件を記録している

AI生成情報と人間の承認を区別している

**運用**

廃止後も必要な情報を保存・追跡できる

リセット

## **17. 総合的な結論と推奨方針**

今回の調査・分析から、最も重要な結論は次のとおりです。

**ISO/IEC/IEEE 12207をInformation Element管理のために活用する場合、12207のプロセス体系と、15289のInformation Item体系を基礎として、独自のInformation Element管理モデルを構築する必要があります。**

規格に記載された文書名をそのままファイル名にするだけでは、十分な情報管理基盤にはなりません。

次の5層を分離して構築することを推奨します。

## **推奨する5層構造**

**Layer 1：Standard & Process Model**

ISO/IEC/IEEE 12207、15288、15289など。プロセスと規格の対応を管理。

**Layer 2：Information Item Model**

Description、Plan、Policy、Procedure、Report、Request、Specification、Recordなど。

**Layer 3：Information Element Model**

Requirement、Architecture、Design、API、Test、Riskなどの情報要素。

**Layer 4：Relationship & Governance Model**

Traceability、Version、Approval、Baseline、Evidence、Quality。

**Layer 5：Information Management Infrastructure**

YAML、JSON Schema、Git、SQLite、検索・分析・AI連携。

### **私が特に推奨する設計上の決定事項**

| 項目     | 推奨                      |
| ------ | ----------------------- |
| 基本規格   | ISO/IEC/IEEE 12207:2026 |
| 情報項目   | ISO/IEC/IEEE 15289:2019 |
| 情報管理単位 | Information Element     |
| 情報の正本  | YAML                    |
| 構造定義   | JSON Schema             |
| 人間向け説明 | Markdown                |
| 変更管理   | Git                     |
| 検索・分析  | SQLite                  |
| 関係管理   | Traceability Graph      |
| 情報の出所  | Provenance              |
| 情報の根拠  | Evidence                |
| 情報の信頼性 | Confidence              |
| 情報の品質  | Quality Rules           |
| 情報の状態  | Lifecycle Status        |
| 承認     | Approval Workflow       |

### **特に重要な考え方**

Information Elementを中心に設計することによって、従来の文書中心のソフトウェア開発から、情報中心のソフトウェア開発へ移行できます。

これによって、

- 文書を作るために情報を重複入力する必要がなくなる。
- 一つの情報を複数の成果物で再利用できる。
- 情報間の依存関係を機械的に追跡できる。
- 変更の影響範囲を自動分析できる。
- AIが情報を生成・検査・更新できる。
- 開発終了後も情報資産を継続的に利用できる。

という効果が期待できます。

**最終的には、Information Elementを開発ライフサイクル全体の共通データモデルとして位置付けることが、最も重要な設計方針です。**

## **18. 参考規格・一次情報**

調査の基礎として参照すべき一次情報を整理します。

1. [ISO/IEC/IEEE 12207:2026 — Software life cycle processes](https://www.iso.org/standard/90219.html?utm_source=chatgpt.com)：現行のライフサイクルプロセス規格。
2. [ISO/IEC/IEEE 15289:2019 — Content of life-cycle information items](https://standards.ieee.org/ieee/399/7196/?utm_source=chatgpt.com)：情報項目の内容を定義する規格。
3. [ISO/IEC/IEEE DIS 15289](https://www.iso.org/standard/94699.html?utm_source=chatgpt.com)：次期15289の改訂状況。
4. [IEEE Standards — 12207](https://standards.ieee.org/ieee/12207/11416/?utm_source=chatgpt.com)：12207の発行・改訂情報。
5. [IEEE Standards — 15289](https://standards.ieee.org/ieee/15289/7196/?utm_source=chatgpt.com)：15289の改訂プロジェクト情報。
6. [ISO — 15289:2019](https://www.iso.org/standard/74909.html?utm_source=chatgpt.com)：15289の現行版・改訂状況。

なお、規格本文は著作権で保護されています。本ガイドラインは公開されている規格情報を基礎とした独自の整理・提案であり、規格本文の完全な代替や適合性認証を保証するものではありません。

**保存ファイル名の推奨：**

`iso-iec-ieee-12207-information-element-guideline.md`

現在設計しているAP Development Informationの標準体系では、このガイドラインをInformation Elementの基本設計資料として位置付け、別途 `information-element-model.md`、`information-element-schema.md`、`information-element-relationship-model.md` などに具体的な機械可読仕様を分離していく構成が適切です。