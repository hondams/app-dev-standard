# **ISO/IEC/IEEE 42010 実践ガイドライン**

\*\*ISO/IEC/IEEE 42010（Systems and software engineering — Architecture description）\*\*を中心に、関連する国際規格、アーキテクチャ設計手法、記述モデル、成果物、実践プロセスを体系的に整理し、実際のソフトウェア開発で活用するためのガイドラインとしてまとめます。

単なる規格の解説ではなく、次のことを実現できる内容を目指します。

- ISO/IEC/IEEE 42010の概念・要求事項を正しく理解する。
- アーキテクチャをどのように検討・設計するかを理解する。
- ステークホルダーの関心事（Concern）を漏れなく抽出する。
- アーキテクチャビュー、ビューポイント、モデルを適切に使い分ける。
- アーキテクチャ決定（ADR）と設計根拠を追跡可能にする。
- 要求・設計・実装・テストとのトレーサビリティを確立する。
- 大規模・複数技術・複数システムの開発にも適用できるようにする。
- AIエージェントを利用した設計・文書作成・レビューにも対応する。

特に重要なのは、**ISO/IEC/IEEE 42010は特定のアーキテクチャ設計手法を指定する規格ではなく、アーキテクチャをどのように記述・整理・説明するかを規定する規格**だという点です。

したがって、実際の開発では、42010を中心に、設計プロセス、品質モデル、モデリング言語、アーキテクチャ評価手法などを組み合わせる必要があります。

## **1. 規格の基本情報と位置付け**

### **1.1 ISO/IEC/IEEE 42010とは**

[ISO/IEC/IEEE 42010:2022](https://images.openai.com/static-rsc-4/AcVd67fBjTKtiJEV5xoUT1gLB19jQJ_swRmx5llD93MJouCU35Vazo51sir9WrmNS6vgkLhkcH2uWCQ_bxaW7P_ej6iSSsP1sFY-Dg95R3b1yLMqj8ZwtVmXoudnjClUSdJG18HD-y3xlRd39LfGsS6qb_Pjr8wif35hUnR75a0?purpose=inline)

**ISO/IEC/IEEE 42010:2022**

- 正式名称：Software, systems and enterprise — Architecture description
- 第2版（Edition 2）
- 発行：2022年11月
- 発行機関：ISO / IEC / IEEE
- 技術委員会：ISO/IEC JTC 1/SC 7
- 全62ページ

  2011年版を技術的に改訂した現行の第2版です。

[image](https://www.google.com/s2/favicons?domain=https://www.iso.org\&sz=32)

Architecture description+3

公式資料：

- [ISO公式：ISO/IEC/IEEE 42010:2022](https://www.iso.org/standard/74393.html?utm_source=chatgpt.com)
- [IEC公式：規格情報](https://webstore.iec.ch/en/publication/80194?utm_source=chatgpt.com)
- [IEEE公式：規格情報](https://standards.ieee.org/ieee/42010/6846/?utm_source=chatgpt.com)

### **1.2 何を規定しているのか**

42010が規定するのは、アーキテクチャそのものの正解ではなく、アーキテクチャを説明する成果物（Architecture Description：AD）の構造と表現方法です。

具体的には次の5つが重要です。

1. **Architecture Description（AD）**：アーキテクチャ記述全体。
2. **Architecture Description Framework（ADF）**：アーキテクチャ記述を構成するための枠組み。
3. **Architecture Viewpoint**：特定の関心事を扱うための視点と記述規約。
4. **Architecture View**：特定のViewpointに従って作成したアーキテクチャの表現。
5. **Model Kind**：Viewを構成するモデルの種類と、そのモデルを作成・解釈するための規約。

また、Architecture Description Language（ADL）についても要求事項を定めています。

重要なのは、これらが単なるドキュメントの章立てではなく、関係性を持つ概念として定義されていることです。

[image](https://www.google.com/s2/favicons?domain=https://www.iso.org\&sz=32)

Architecture description+1



### **1.3 42010が規定しないこと**

導入時に誤解しやすい点です。

| 項目                        | 42010の位置付け |
| ------------------------- | ---------- |
| アーキテクチャ設計プロセス             | 規定しない      |
| 設計手法                      | 規定しない      |
| UMLなどのモデリング言語             | 特定しない      |
| アーキテクチャの正解                | 規定しない      |
| 使用するツール                   | 特定しない      |
| ドキュメント形式                  | 特定しない      |
| アーキテクチャ記述の構造・表現           | 規定する       |
| Viewpoint・Model Kindの要求事項 | 規定する       |
| AD・ADF・ADLの適合性            | 規定する       |

つまり、42010に準拠していることと、優れたアーキテクチャであることは同じではありません。

42010に従って適切に記述し、そのアーキテクチャが要求や品質特性を満たすかどうかを、別途評価する必要があります。

[image](https://www.google.com/s2/favicons?domain=https://www.iso.org\&sz=32)

Architecture description+1



## **2. 2011年版と2022年版の違い**

2022年版を基準に運用することを推奨します。

| 比較項目      | 2011年版                  | 2022年版                             |
| --------- | ----------------------- | ---------------------------------- |
| 対象の呼称     | System of Interest（SoI） | Entity of Interest（EoI）            |
| 適用対象      | 主にシステム                  | システム以外も含む広範なエンティティ                 |
| Framework | Architecture Framework  | Architecture Description Framework |
| 規格体系      | 当時の体系                   | 42020・42030との整合を強化                 |
| 基本的な目的    | アーキテクチャ記述               | 同左                                 |

特に重要な変更は次の2つです。

**① System of InterestからEntity of Interestへ**

2022年版では、システムだけではなく、企業、製品、サービス、技術、事業領域、システム群なども対象として扱いやすくなりました。

**② Architecture FrameworkからArchitecture Description Frameworkへ**

Architecture Description Framework（ADF）という用語を明確に定義し、アーキテクチャ記述の枠組みと、アーキテクチャ評価フレームワークなどを区別しています。

[image](https://www.google.com/s2/favicons?domain=https://webstore.ansi.org\&sz=32)

webstore.ansi.org+2

## **3. 42010を理解するための基本概念**

ここが実践上、最も重要な部分です。

### **3.1 ArchitectureとArchitecture Descriptionの違い**

この2つを混同してはいけません。

- Architecture：対象の本質的な構造・性質・相互関係・振る舞い・設計原則など。
- Architecture Description：それらを説明・伝達するために作成する成果物。

例えば、ある業務システムについて考えます。

**Architecture**

システムの本質的な構造・性質

- コンポーネント構造
- データの流れ
- システム間連携
- 品質特性
- 設計原則

説明・表現する

**Architecture Description（AD）**

アーキテクチャを説明する成果物

- Context View
- Logical View
- Deployment View
- Data View
- Security View
- ADR
- 各種モデル・関係性

Architectureは対象についての概念であり、ADはそれを説明するための情報です。

ADを更新しただけで、実際のシステムのArchitectureが変更されたことにはなりません。逆に、実装が変更されたのにADが更新されていなければ、実態と説明が乖離します。

### **3.2 Entity of Interest（EoI）**

アーキテクチャ記述の対象です。

対象は次のようなものが考えられます。

- ソフトウェアアプリケーション
- 情報システム
- 業務システム
- システム・オブ・システムズ
- 企業・組織
- 製品・サービス
- 製品ライン
- 技術プラットフォーム
- ビジネスドメイン

実践では、ADを作成する前に、対象範囲と境界を明確にする必要があります。

### **3.3 Stakeholder（ステークホルダー）**

対象に対して関心や利害を持つ個人・チーム・組織などです。

| ステークホルダー  | 主な関心事        |
| --------- | ------------ |
| 経営者       | 投資対効果、事業継続   |
| 業務責任者     | 業務適合性、業務効率   |
| システム利用者   | 操作性、応答性      |
| アーキテクト    | 構造、技術選択、拡張性  |
| 開発者       | 実装可能性、保守性    |
| テスター      | テスト容易性、検証可能性 |
| 運用担当者     | 可用性、監視、復旧    |
| セキュリティ担当者 | 認証、認可、脆弱性    |
| データ管理者    | データ整合性、品質、管理 |
| 外部システム管理者 | 接続方式、契約、互換性  |

重要なのは、ステークホルダーを単に列挙するのではなく、それぞれの関心事を明確にすることです。

### **3.4 Concern（関心事）**

Concernとは、ステークホルダーが対象に対して持つ関心・要求・懸念です。

例えば、次のように整理できます。

| Concern ID | 関心事       | 関係者      | 重要度 |
| ---------- | --------- | -------- | --- |
| CON-001    | システムの可用性  | 運用責任者    | 高   |
| CON-002    | データの機密性   | セキュリティ担当 | 高   |
| CON-003    | 大量データ処理性能 | 業務責任者    | 高   |
| CON-004    | 将来の機能拡張   | 開発責任者    | 中   |
| CON-005    | 運用コスト     | 経営者      | 中   |

Concernは機能要求だけではありません。

性能、セキュリティ、運用、法令、コスト、組織、技術、社会的影響など、幅広いものが含まれます。

[image](https://www.google.com/s2/favicons?domain=https://www.iso.org\&sz=32)

Architecture description+1



## **4. Architecture Viewpoint・Architecture View・Model Kind**

この3つは、42010を実務に適用するうえで特に重要です。

### **4.1 ViewpointとViewの違い**

**Architecture Viewpoint（視点）**

何を、誰のために、どのようなルールで表現するかを定義する。

例：論理構造を説明するための視点

Viewpointに従って作成

**Architecture View（ビュー）**

Viewpointに基づいて、実際の対象を表現したもの。

例：顧客管理システムの論理構造図

Viewを構成する

**View Component（ビュー構成要素）**

Viewを構成する個々の表現・情報。

例：コンポーネント図、説明文、表、モデル、外部情報から導出した表現

例えば、論理構造を説明する場合です。

| 概念             | 実例                    |
| -------------- | --------------------- |
| Concern        | 保守性、変更容易性             |
| Viewpoint      | 論理構造Viewpoint         |
| View           | アプリケーション論理構造View      |
| View Component | コンポーネント構成図            |
| Model Kind     | UML Component Diagram |
| Model          | 実際のコンポーネント図           |

**重要：Viewpointは設計図そのものではありません。設計図を作成・解釈・利用するための規約です。**

### **4.2 Viewpointに定義すべき内容**

実践では、Viewpointごとに次の情報を定義します。

| 項目                   | 内容             |
| -------------------- | -------------- |
| Viewpoint ID         | 一意の識別子         |
| Name                 | Viewpoint名     |
| Purpose              | 目的             |
| Stakeholders         | 対象ステークホルダー     |
| Concerns             | 対象とするConcern   |
| Scope                | 対象範囲           |
| Model Kinds          | 使用するModel Kind |
| Conventions          | 表記規約・記述ルール     |
| Analysis Methods     | 分析・評価方法        |
| Consistency Rules    | 整合性ルール         |
| Required Information | 必須記載情報         |
| Outputs              | 作成する成果物        |

例えば、Security Viewpointの場合：

- Purpose：セキュリティ構造を説明する。
- Stakeholders：セキュリティ担当者、運用担当者、開発者。
- Concerns：認証、認可、機密性、完全性、監査。
- Model Kinds：Trust Boundary Diagram、Data Flow Diagram、Threat Model。
- Analysis：脅威分析、セキュリティリスク評価。
- Outputs：セキュリティ構造図、脅威一覧、セキュリティ制御一覧。

### **4.3 Model Kind**

Model Kindは、モデルの種類と、それを作成・解釈するための規約です。

代表的なものを整理します。

| Model Kind            | 主な用途         |
| --------------------- | ------------ |
| Context Diagram       | システムの境界と外部関係 |
| Component Diagram     | コンポーネント構造    |
| Package Diagram       | パッケージ構造      |
| Class Diagram         | 静的構造         |
| Sequence Diagram      | オブジェクト間の相互作用 |
| Activity Diagram      | 処理・業務フロー     |
| State Machine Diagram | 状態遷移         |
| Deployment Diagram    | 配置構造         |
| ER Diagram            | データ構造        |
| Data Flow Diagram     | データの流れ       |
| BPMN                  | 業務プロセス       |
| Threat Model          | 脅威とセキュリティ対策  |
| Dependency Graph      | 依存関係         |
| Network Diagram       | ネットワーク構造     |

注意点として、これらは実務で利用できるModel Kindの候補です。42010自体が特定の図法を必須指定しているわけではありません。

### **4.4 どのようにViewpointを分けるべきか**

Viewpointは、システムの技術的な階層だけで分けるべきではありません。

重要なのは、ステークホルダーのConcernを解決できることです。

例えば、次のようなViewpoint構成が考えられます。

**Architecture Viewpoint Catalog**

**Business Viewpoint**

業務・組織・業務プロセス・事業価値

**Context Viewpoint**

システム境界・外部システム・利用者・連携

**Functional / Logical Viewpoint**

機能分割・論理構造・コンポーネント・責務

**Information / Data Viewpoint**

データモデル・データフロー・データ所有権・永続化

**Interface / Integration Viewpoint**

API・メッセージ・外部接続・プロトコル

**Runtime / Behavior Viewpoint**

実行時構造・シーケンス・状態・並行処理

**Deployment / Infrastructure Viewpoint**

サーバー・ネットワーク・クラウド・配置・環境

**Security Viewpoint**

認証・認可・信頼境界・脅威・監査

**Operations Viewpoint**

監視・障害対応・バックアップ・復旧・保守

**Development Viewpoint**

ソースコード構成・ビルド・テスト・開発環境

これは実務向けの推奨カタログであり、42010が要求する固定リストではありません。

1つのConcernを複数のViewpointで扱うこともできます。また、1つのViewが複数のConcernに対応することもできます。

## **5. Architecture DecisionとRationale**

### **5.1 Architecture Decisionとは**

アーキテクチャを決定するうえで重要な選択・判断です。

例えば：

- モノリスかマイクロサービスか。
- RDBMSかNoSQLか。
- 同期通信か非同期通信か。
- Repository Patternを採用するか。
- アプリケーションをどのレイヤーに分割するか。
- 認証方式をどうするか。
- クラウド環境をどう構成するか。

42010では、Architecture Decisionと、その理由を説明するRationaleを重要なアーキテクチャ記述要素として扱います。

### **5.2 DecisionとRationaleを分離する**

次のように記録することを推奨します。

| 項目               | 内容                                          |
| ---------------- | ------------------------------------------- |
| ADR ID           | ADR-001                                     |
| Title            | データアクセス方式の選択                                |
| Status           | Proposed / Accepted / Rejected / Superseded |
| Context          | なぜ判断が必要なのか                                  |
| Concerns         | 関連するConcern                                 |
| Decision         | 採用する方式                                      |
| Alternatives     | 検討した代替案                                     |
| Rationale        | 判断理由                                        |
| Trade-offs       | 利点・欠点                                       |
| Consequences     | 影響・帰結                                       |
| Risks            | 残存リスク                                       |
| Evidence         | 根拠・検証結果                                     |
| Related Elements | 関連する要求・View・設計要素                            |

### **5.3 ADRの実例**

**ADR-001：アプリケーションのデータアクセス方式**

- Context：データアクセスの一貫性と保守性を確保する必要がある。
- Alternatives：
  - A：各画面から直接DBアクセス
  - B：Repository Pattern
  - C：CQRS
- Decision：Repository Patternを採用する。
- Rationale：データアクセス処理を集約し、テスト容易性と変更容易性を確保する。
- Trade-offs：抽象化層が増え、単純なCRUDでは実装量が増加する。
- Consequences：Repositoryインターフェース、実装、DI登録が必要となる。

なお、ADRのこの書式は実践向けの推奨形式です。42010が特定のADRテンプレートを指定しているわけではありません。

### **5.4 ADRで必ず管理したいこと**

特に次の3つが重要です。

1. **なぜその選択をしたのか**
2. **何と比較して選択したのか**
3. **その選択がどこに影響するのか**

単なる技術選定一覧では、アーキテクチャの意思決定を十分に説明できません。

## **6. Correspondence・Correspondence Rule・Consistency**

大規模開発では、これらの概念が非常に重要になります。

### **6.1 Correspondence**

Architecture Description内の異なる要素間の関係を表現します。

例えば：

- 要求とアーキテクチャの対応。
- ConcernとViewの対応。
- ViewとViewの対応。
- ADRとコンポーネントの対応。
- 論理構造と物理配置の対応。
- データモデルとAPI仕様の対応。

### **6.2 Correspondence Rule**

Correspondenceが満たすべきルールです。

例えば：

- すべての重要な品質要求は、少なくとも1つの設計要素と対応している。
- すべての公開APIは、提供するコンポーネントと対応している。
- すべての重要なデータ要素は、データモデルと永続化先が特定できる。
- すべての配置対象コンポーネントは、配置先環境が特定できる。

### **6.3 Consistency**

複数のViewやモデル間で矛盾がないことです。

例えば：

| View A         | View B          | 確認する整合性     |
| -------------- | --------------- | ----------- |
| Logical View   | Deployment View | 配置対象の一致     |
| Component View | Interface View  | インターフェースの一致 |
| Data View      | API View        | データ構造の一致    |
| Security View  | Deployment View | 信頼境界と配置の一致  |
| Runtime View   | Component View  | 実行要素の一致     |
| ADR            | Logical View    | 採用した設計方針の反映 |

### **6.4 推奨するトレーサビリティ**

次の関係を構築することを推奨します。

**Stakeholder**

関係者

**Concern**

関心事

**Requirement**

要求

**Architecture Decision**

設計判断

**Architecture Viewpoint**

視点

**Architecture View**

ビュー

**Design Element**

設計要素

**Implementation / Test**

実装・テスト

概念的なトレーサビリティ構造。実際には多対多の関係や分岐を許容する。

注意したいのは、これが必ず一直線の工程順序になるわけではないことです。

例えば、1つのConcernが複数の要求やADRに関係し、1つのViewが複数のConcernに対応します。

また、実装から設計への逆方向のトレーサビリティも必要です。

2022年版では、2011年版のArchitecture Modelという概念を見直し、View Componentを導入しています。また、複数のAD間のCorrespondenceも扱いやすくなっています。複数システムや複数アーキテクチャを管理する場合には重要な改訂です。

[image](https://www.google.com/s2/favicons?domain=https://webstore.ansi.org\&sz=32)

webstore.ansi.org+2



## **7. Architecture Description Framework（ADF）**

### **7.1 ADFとは**

ADFは、アーキテクチャ記述を構成・管理するための枠組みです。

ADFには、例えば次のようなものがあります。

- Viewpointの定義
- Viewの構成ルール
- Model Kindの定義
- 表記規約
- アーキテクチャ記述の構造
- 要素間の対応関係
- 整合性確認ルール

ADFは、単なるドキュメントテンプレートよりも広い概念です。

### **7.2 代表的なアーキテクチャフレームワーク**

**TOGAF**

![The Enterprise Architect as a Change Agent - SAP Community](images/i31cDHXrtrNyb7M_92106aqNXqXy6XkEQ4Oj6YcmQHkFV8wzbcDMXbyQkLa3zPR6iM0icBGE2QQsMlqjRd8eh8zqVMUfSTWlrLf9R5Jv6XfKY9cju-VoKUpBNsOvBoSahb5F_Q0qPpd3IqEGXDrsa0qS8.jpg)

エンタープライズアーキテクチャを構築・管理するためのフレームワーク。ADMを中心に、Business、Data、Application、Technologyなどを扱う。

適用：企業全体・複数システム

[The Open Group公式](https://www.opengroup.org/togaf?utm_source=chatgpt.com)

**DoDAF**

![What is the infrastructure domain? – Simplicity is a form of art...](images/qjRVMUtZAeqZBghgJavOWYT5Pr2s0H6QJmxujXkkZjMB5h2fTdBQo9JtQnzaQeF5ihzRdOwj2sfli0a5yOoXLe33jgV8S_moKz7U749y7Ep6COLToRJ-RhyGiAyBE7VvJkhmR1vvrfB6AahfpjHl2xFPW.jpg)

米国国防総省のアーキテクチャフレームワーク。複雑な組織・システム・運用構造の記述に適している。

適用：大規模システム・システム群

[DoD公式](https://dodcio.defense.gov/Library/DoD-Architecture-Framework/?utm_source=chatgpt.com)

**UAF**

![3DSwym Communities | Dassault Systèmes®](images/PyUGkYFoyGIHLfLNmzQKj0sFl1OjqH9NVWHhmCG5yjmUALEsuluVcQNVW94WqTdITz_XNMHSnPd8ZZOZ74m9yzdMQYr3C96qGvPe4sAP1E1DPyYOx2RRy9_aZKo2A41mF_vN1w7idH9JSXe76OEfAksdD.jpg)

企業・システム・ミッションなどを統合的に表現するためのフレームワーク。SysMLなどのモデリングと組み合わせて利用する。

適用：複雑な統合アーキテクチャ

[OMG公式](https://www.omg.org/uaf/?utm_source=chatgpt.com)

**ArchiMate**

![ArchiMate Examples - Holistic Enterprise Development](images/NGRcm1xTZ2SjY5TezTbDGbavsEgaCos6-2I-2YvKkemWwfiD-rNlvMheaoiufiUAvvvZS7wpeuE8OWKwdtLI60JYDlDYHhettv9cdolrqN34gvr2j6IvFdITZR1L0_J6GNLYfRmtso90fOBEvwtz2Kvbt.jpg)

ビジネス・アプリケーション・テクノロジーなどを統一的にモデル化するための言語。

適用：企業アーキテクチャ・システム間関係

[The Open Group公式](https://www.opengroup.org/archimate-forum/archimate-overview?utm_source=chatgpt.com)

重要な区別：

| 種類                                  | 代表例                |
| ----------------------------------- | ------------------ |
| Architecture Description Standard   | ISO/IEC/IEEE 42010 |
| Architecture Process Standard       | ISO/IEC/IEEE 42020 |
| Architecture Evaluation Framework   | ISO/IEC/IEEE 42030 |
| Enterprise Architecture Framework   | TOGAF、DoDAF        |
| Architecture Modeling Language      | ArchiMate、SysML    |
| Architecture Documentation Template | arc42              |

これらは同じものではありません。

### **7.3 実務での選択**

私の推奨は次のとおりです。

- 一般的なソフトウェア開発：42010 + arc42 + UML + C4 Model
- 大規模な企業システム：42010 + TOGAF + ArchiMate
- 複雑なシステム統合：42010 + 42020 + UAF / SysML
- 複数システムの全体管理：42010 + TOGAF + 適切なドメイン別フレームワーク

特定のフレームワークを42010と同一視せず、必要な要素を組み合わせることが重要です。

## **8. 関連する国際規格の体系**

42010だけでは、アーキテクチャのライフサイクル管理や評価まで十分にカバーできません。

関連規格を役割別に整理します。

### **8.1 中核となる42000番台**

**ISO/IEC/IEEE 42010**

# **Architecture Description**

何を、どのように記述するか

**42020**

Architecture Processes

どう管理・実行するか

**42030**

Architecture Evaluation

どう評価するか

**ISO/IEC/IEEE 15288・12207**

システム・ソフトウェアのライフサイクルとの統合

### **8.2 関連規格一覧**

| 規格                        | 名称・主な役割                           | 42010との関係     |
| ------------------------- | --------------------------------- | ------------- |
| ISO/IEC/IEEE 42010:2022   | Architecture Description          | 中核            |
| ISO/IEC/IEEE 42020:2019   | Architecture Processes            | アーキテクチャ活動の管理  |
| ISO/IEC/IEEE 42030:2019   | Architecture Evaluation Framework | アーキテクチャ評価     |
| ISO/IEC/IEEE 15288:2023   | System Life Cycle Processes       | システムライフサイクル   |
| ISO/IEC/IEEE 12207:2026   | Software Life Cycle Processes     | ソフトウェアライフサイクル |
| ISO/IEC/IEEE 24748-1:2024 | Life Cycle Management             | ライフサイクル管理指針   |
| ISO/IEC/IEEE 15289:2019   | Life-cycle Information Items      | 文書・情報成果物      |
| ISO/IEC 25010:2023        | Product Quality Model             | 製品品質モデル       |
| ISO/IEC 25019:2023        | Quality-in-use Model              | 利用時品質モデル      |

各規格の役割をもう少し詳しく見ます。

### **8.3 ISO/IEC/IEEE 42020 — Architecture Processes**

特に重要

ISO/IEC/IEEE 42020:2019

アーキテクチャのガバナンス、管理、構想、評価、詳細化などのプロセスを定義する規格です。

主なプロセス領域は次のとおりです。

- Architecture Governance
- Architecture Management
- Architecture Conceptualization
- Architecture Evaluation
- Architecture Elaboration
- Architecture Enablement

42010が成果物の記述方法を扱うのに対して、42020はアーキテクチャ活動の進め方を扱います。

2025年のレビューでも現行版として確認されています。

[image](https://www.google.com/s2/favicons?domain=https://www.iso.org\&sz=32)

Architecture processes+2



公式資料：[ISO 42020公式](https://www.iso.org/standard/68982.html?utm_source=chatgpt.com)

### **8.4 ISO/IEC/IEEE 42030 — Architecture Evaluation Framework**

特に重要

ISO/IEC/IEEE 42030:2019

アーキテクチャの評価方法を体系化する規格です。

主な評価目的：

- ステークホルダーのConcernに対応できているか。
- 品質要求を満たせるアーキテクチャか。
- アーキテクチャの価値を評価できるか。
- 複数のアーキテクチャ案から選択できるか。
- リスクと機会を識別できるか。
- アーキテクチャ目標への進捗を確認できるか。

特に、代替案の比較や設計判断の根拠を明確にする際に役立ちます。

[image](https://www.google.com/s2/favicons?domain=https://www.iso.org\&sz=32)

ISO+2



**2026年12月時点の注意点：** 42030の第2版は改訂作業中です。ISOではAWI（Approved Work Item）として登録され、作業中のドラフトが存在します。現時点では公開済みの2019年版を基準にし、改訂版の正式発行後に移行判断するのが適切です。

[image](https://www.google.com/s2/favicons?domain=https://www.iso.org\&sz=32)

Architecture evaluation framework+1



### **8.5 ISO/IEC/IEEE 15288 — System Life Cycle Processes**

ISO/IEC/IEEE 15288:2023

システム全体のライフサイクルプロセスを定義します。

対象はソフトウェアだけではなく、ハードウェア、人的要素、サービス、設備、システム間連携などを含むシステムです。

42010との関係：

- システム要求からアーキテクチャを導出する。
- システムアーキテクチャを記述する。
- アーキテクチャを実現する。
- システム全体として検証・妥当性確認する。
- 運用・保守・廃止までアーキテクチャ情報を管理する。

2023年5月発行の第2版が確認できます。

[image](https://www.google.com/s2/favicons?domain=https://www.iso.org\&sz=32)

System life cycle processes



### **8.6 ISO/IEC/IEEE 12207 — Software Life Cycle Processes**

ISO/IEC/IEEE 12207:2026

ソフトウェアのライフサイクルプロセスを定義します。

2026年4月に第2版が発行されています。以前の2017年版を参照している資料を利用する場合は、規格の版を区別してください。

[image](https://www.google.com/s2/favicons?domain=https://www.iso.org\&sz=32)

Software life cycle processes+1



42010との関係：

- ソフトウェア要求をアーキテクチャに反映する。
- ソフトウェアアーキテクチャを記述する。
- 詳細設計・実装へ展開する。
- アーキテクチャとテストの対応を確保する。
- 保守・変更時にアーキテクチャを更新する。

### **8.7 ISO/IEC/IEEE 24748-1 — Life Cycle Management**

ISO/IEC/IEEE 24748-1:2024

15288・12207のライフサイクルプロセスを、どのようなライフサイクルモデルや段階に適用するかを考える際の指針です。

アーキテクチャを一度作成して終わりにせず、ライフサイクル全体で維持するために重要です。

[image](https://www.google.com/s2/favicons?domain=https://www.iso.org\&sz=32)

ISO+1



### **8.8 ISO/IEC/IEEE 15289 — Documentation**

ISO/IEC/IEEE 15289:2019

ライフサイクルに関する情報成果物の目的・内容を扱います。

42010によるArchitecture Descriptionを、組織・プロジェクトの正式な成果物として管理する場合に参考になります。

2025年に確認された2019年版が現行として掲載されていますが、後継DISの公開予定も記載されているため、改訂状況を継続確認する必要があります。

[image](https://www.google.com/s2/favicons?domain=https://www.iso.org\&sz=32)

ISO+1



### **8.9 ISO/IEC 25010・25019 — 品質モデル**

ISO/IEC 25010:2023

製品品質を定義するためのモデルです。

2023年版では9つの品質特性を定義しています。

| 品質特性                   | アーキテクチャ上の検討例 |
| ---------------------- | ------------ |
| Functional suitability | 機能分割、機能網羅性   |
| Performance efficiency | 性能、スケーラビリティ  |
| Compatibility          | 相互運用性、共存性    |
| Interaction capability | 利用者との対話、操作性  |
| Reliability            | 可用性、障害耐性     |
| Security               | 認証、認可、機密性    |
| Maintainability        | モジュール性、変更容易性 |
| Flexibility            | 適応性、拡張性      |
| Safety                 | 危険・リスクの抑制    |

旧2011年版とは特性の構成が異なるため、旧版の品質特性をそのまま2023年版に当てはめないようにします。

[image](https://www.google.com/s2/favicons?domain=https://www.iso.org\&sz=32)

Product quality model



また、ISO/IEC 25019:2023は、実際の利用状況における品質を扱います。利用者視点の品質を検討する際に組み合わせると有効です。

[image](https://www.google.com/s2/favicons?domain=https://www.iso.org\&sz=32)

Quality-in-use model



## **9. アーキテクチャ設計・記述に利用する技術と手法**

42010を実際に使うためには、記述・分析・評価の手段を選ぶ必要があります。

### **9.1 C4 Model**

![System context diagram | C4 model](images/dv3OB-oUY-RZBNf2TPjZmn493I1ctUCskuPZ3747ZBrJNrMUt7KikJRlO6gzRxbkPkV7tmP9-xSq5acOp27a9cM8MzWAsLr0BquAuCLOsDoZrpd50J9jr1ytSDzbhRr_BdriW35-7O6PPmw6c55JgeG6r.jpg)

![StarUML](images/hn6vXkqMpp3pLr1AgFwQqDuGS-DucUNS5hBXBvaGW0HX4Ov5k6qs4QxR_oIJyJG79a5aNnKX9nDJ0rb6-e2olpLxyOgUdTD7k6FVAxPaD2zrYDbHeIZDO_28jxLSGCJMGeRZ8OfouW6rl0sv-cfLGdBzJ.jpg)

![Best Practices for Effective Software Architecture Documentation — bool.dev](images/BpRw35om49YoLNQ1QJAdskxx7guaJHT7Z8AlIZ3MjkC8MrZYJSoyEHfG5EWZHjW76ivmPFYkiVLMTuSsqEuZ_Ncaz4Qc5-j6jIsPrDCPgsguhGETHPZNV2LSA7VMF5-YKYf4-jAWBcOnsQI5DCEfE8MX-.jpg)

![](images/raEBh2dELubm35y7VQj111EbJyAYRh2uODDQ9XEO_0JXEhDHOCqJchMf1ZcLCkkC-Qi3UQg0GJHV3AjYCO2N2bxdCJjx1e9tpDcNqWC5Dl_WRnhhZCViimQRn0A2OE9v4a3xjOywNUA5ZOaZzC3n6BUK5.jpg)

![](images/pf02uV7wP4cDZIrSznbZRnuQzjU8gQgr8JkfE1In_OZFAgVGlKaj0MqjI7kGbC0g1FdIXCM-TxFZ9oFazIvvwrEzAR98VC5zf6HwtBp1U7B2MW0luvpYALbMj0inlwXGpVlN1r4QIU8-9ijS0GSuPC6BW.jpg)

![](images/aMRrs0HHfSpUlXqlYGwknc1LQMNhuixiRlBQBdOnAeqqSSY2unmh4YhdHygIaaY4ZJkYtnjymgndn8zsZHZ2p1ULQPCkJUdodsKapZ_C2jOKT9g00oockgyS7xJCfKX8o37pezLzD69UgeqNXxWvXlwXE.jpg)

C4 Modelは、ソフトウェアアーキテクチャを階層的に説明するためのモデルです。

主な階層：

1. System Context
2. Container
3. Component
4. Code

さらにDeployment Diagramなども利用できます。

適用例：

| C4        | 主に説明する内容         |
| --------- | ---------------- |
| Context   | システムと外部の関係       |
| Container | アプリケーション・DB・実行単位 |
| Component | 内部コンポーネント        |
| Code      | クラスなどの実装構造       |

42010との対応では、C4の各図をView Componentとして利用し、対応するViewpointの規約を定義する方法が考えられます。

公式：[C4 Model](https://c4model.com/?utm_source=chatgpt.com)

### **9.2 UML**

![UML Diagram - Everything You Need to Know About UML Diagrams](images/v4fP2sY4o9NR2PljBxGtDXeJIqZ_Y4xpnG6HTKQ8mA6KbKGXoGks1YDo1ywlTm1O5WIlXbovkyvDLG-0fthLiLMy4VlFKy6eYWJ9MJB_I19-MdR7D5H-T5wnXoK_0XCq3cYljdFY6pZnSY2P7hk9vMNp8.jpg)

![シーケンス図のビュー定義 | Next Design User's Manual](images/7hXwz-lWay9OcxnpbXyhVFb3SXlsW4RcrYQt1PUib4t9hGiuQP8DcMlTYlsRSxyCp-ObHjXHW4zD-tG8yEHOVhFNptxB3gA00i5Ofx-O9J8H4ozy2xfeCOwRALTEV9Hku73TpyNmoKbh4R0EFajTQp7xG.jpg)

![Deployment Diagram Software engineering.pptx](images/FM_lZS5ObyXJR8ekVGAfDsJIPDtE1om6U_PqA9CzouVCTGbYMWyr6cAc0zMRHLIq8RtzHg7y3j5s1NUkfh8pCWQXDx3-ql6etpIUpda6K5VtEv_-71xO2xODdpfI57TMUpYYUZJDP5JCJW_qVMBkJn9nn.jpg)

![](images/O9Z65-54Y6c7nYKId1-_kkEvjmcCL7m1diwFtJZoxjyhMzx7jtsZkWX1-u7eqQJGL40VwCDJDeDTJr2oHdkhVf08Gq62Q_C_QlCUqUW578mvdVWO1NbcisBxFe96-BgsIz1KISSR17IpvlPAv_IoIOBD_.jpg)

![](images/aVObRVy1rkOPQtBTSYbFx-2-mrw0KsRjn0dhf0QBCPNZft_6XVeuM_m9FfTK0GkdhiXHJbn4459M0t3sB3TanudkFSAunr_x85vCaxBLfTAx3RYGbCcam3Thae_m8mX09_TGfnxhIwuSj2TV28bEwqj9b.jpg)

![](images/klZismVNcDlWsRHBLxnuMAvfwj46hqYoxc546JvpA6IwMeF_6cWUKO-_ObkWxTlGOw8mQ8NR5CLSiD47pCobpKpi9jy0fOZLm4xdEd1sUCBvnIes14ug2Xpz58pNqzhcYLEfebMgNr9g3cdcqbYXKrySL.jpg)

![](images/m8CNBBZc7U_9hmeJVEGtwDAbsOwtBxI6P5Zg8It1IuA990plJh2vuKQlYgVVG40-KaKHbyM8AACQ_1Fj943hzx3zdJfXBPaqMG5DnBbkTWZKhJ51FFEDAfa84BmU0EHVZe_RTlBx5-qqO0ifrth6Aw_0u.jpg)

![](images/mJcNQXnf8E-L8xiN1issiGMHZq5oYwuSt-zKiWAwPO2Frt5oTICC7oOZ6YrAH8qI89hFtpPUjIxWmlfqTNqld9jF6sM4bDJo3BgVk-Jh4xCEwrnLTm8w7xV9-f7j0wBSMGpdyDa323vGZwiINwkZ-Bhxm.jpg)

![](images/6q2ZtVm4UcvTNEF2epZLzI7FWZMWkAA8gb2fKQDQg9fGQA-22ODuZQotu_vVowf8wlF9XSv7eL1IdW6mcQSDSs5mDNMrEj83Gk7-tdF4J0j6DCVhJTISJCV2NvbWy3DhlS19oHtY71iyoJtatVWs2-PoV.jpg)

![](images/qIFaB1cFcGpgUFXNHKmZS4dO0eg55SmRtRkLx4bikuOYHbUsNexMXJnIvOFd1o1UPE-6_VsLRUyKFCM-dQogKmvr_TUPQFKCKeOuSbq52rxb-Z-BH9A9uJSGBHMPPfctTrFBwA-3mAmd7gUXalLQD5Q7s.jpg)


UMLは、ソフトウェア構造や振る舞いを記述するための標準化されたモデリング言語です。

42010におけるModel Kindの実装手段として利用できます。

特に重要な図：

- Component Diagram
- Package Diagram
- Class Diagram
- Sequence Diagram
- Activity Diagram
- State Machine Diagram
- Deployment Diagram

公式：[OMG UML](https://www.omg.org/spec/UML/?utm_source=chatgpt.com)

### **9.3 SysML**

SysMLは、システム全体の要求・構造・振る舞い・制約などを記述するためのモデリング言語です。

ソフトウェア単体よりも、ハードウェア、ソフトウェア、人的要素を含むシステム全体を扱う場合に有効です。

公式：[OMG SysML](https://www.omg.org/sysml/?utm_source=chatgpt.com)

### **9.4 ArchiMate**

ArchiMateは、ビジネス・アプリケーション・テクノロジーなどの関係を記述する言語です。

企業全体のアーキテクチャと個別アプリケーションのアーキテクチャを接続する際に適しています。

### **9.5 arc42**

![Leanpub: Publish Early, Publish Often](images/sq616CZDRLG5QKCge3QM0g4KkIoLNkWANuSOKxoJQAfDVigE7Ay75nfrgGa3EQfA05dVgGupZKt1SvEPjTd1MIWq38WLIaE6W5-UnUkXjfu1mWB3Ib_eROJoPoV6kQv3QeQvNIhYm8hTq6LNg8nUnVBPS.jpg)

[leanpub.com](https://leanpub.com/arc42-faq/read?utm_source=chatgpt.com)

arc42は、実務でアーキテクチャ情報を整理するためのオープンなテンプレート・方法論です。

12のセクション：

| No. | セクション                    |
| --- | ------------------------ |
| 1   | Introduction and Goals   |
| 2   | Architecture Constraints |
| 3   | Context and Scope        |
| 4   | Solution Strategy        |
| 5   | Building Block View      |
| 6   | Runtime View             |
| 7   | Deployment View          |
| 8   | Crosscutting Concepts    |
| 9   | Architecture Decisions   |
| 10  | Quality Requirements     |
| 11  | Risks and Technical Debt |
| 12  | Glossary                 |

42010の概念を実務的なドキュメント構成に落とし込むための有力な選択肢です。

[image](https://www.google.com/s2/favicons?domain=https://arc42.org\&sz=32)

arc42+1



公式資料：

- [arc42 Template](https://arc42.org/overview/?utm_source=chatgpt.com)
- [arc42 Method](https://arc42.org/method/?trk=article-ssr-frontend-pulse_little-text-block\&utm_source=chatgpt.com)
- [Building Block View](https://docs.arc42.org/section-5/?utm_source=chatgpt.com)
- [Runtime View](https://docs.arc42.org/section-6/?utm_source=chatgpt.com)

## **10. アーキテクチャ評価手法**

アーキテクチャは、図面が完成しただけでは十分ではありません。

重要なのは、ステークホルダーのConcernを満たせるか、品質要求を達成できるか、設計上のリスクが許容できるかを評価することです。

### **10.1 ATAM**

ATAM（Architecture Tradeoff Analysis Method）は、アーキテクチャの品質特性とトレードオフを分析する手法です。

主な分析対象：

- Performance
- Availability
- Security
- Modifiability
- Usability
- Interoperability

例えば、セキュリティを強化すると性能が低下する場合があります。

また、可用性を高めるために冗長構成を採用すると、運用コストと複雑性が増加します。

ATAMでは、こうした品質特性間の影響やリスクを体系的に検討します。

### **10.2 Quality Attribute Scenario**

品質要求は、曖昧な言葉だけで管理しないことが重要です。

例えば「性能が良いこと」という要求では、設計評価ができません。

次のように具体化します。

| 項目               | 例              |
| ---------------- | -------------- |
| Source           | 業務利用者          |
| Stimulus         | 大量データの検索       |
| Environment      | 通常稼働時          |
| Artifact         | 検索API          |
| Response         | 検索結果を返す        |
| Response Measure | 95パーセンタイルで2秒以内 |

このようなシナリオを使うと、アーキテクチャの設計目標と検証基準を接続できます。

### **10.3 評価の種類**

| 評価                              | 目的            | 実施タイミング |
| ------------------------------- | ------------- | ------- |
| Architecture Review             | 設計内容の妥当性確認    | 設計中     |
| Architecture Trade-off Analysis | 選択肢と影響の比較     | 設計判断時   |
| Quality Attribute Analysis      | 品質特性の達成可能性    | 設計中     |
| Risk Analysis                   | アーキテクチャリスクの識別 | 設計中・変更時 |
| Conformance Review              | 規約・標準への適合確認   | 各レビュー   |
| Architecture Fitness Check      | 実装と設計の整合性確認   | 開発中・継続的 |

42030は評価を体系化するための基盤として利用し、具体的な評価手法はプロジェクトに合わせて選択することを推奨します。

## **11. ISO/IEC/IEEE 42010に基づく実践プロセス**

ここからは、規格の概念を実際の開発活動に落とし込みます。

以下は42010と42020、15288、12207などを組み合わせた推奨プロセスです。42010そのものがこの順序を規定しているわけではありません。

### **11.1 全体プロセス**

1. **対象・スコープの定義**

   Entity of Interest、境界、目的、前提条件を定義する。
2. **ステークホルダーの識別**

   関係者、役割、責任、期待を明確にする。
3. **Concernの抽出**

   業務、機能、品質、運用、セキュリティ、制約などを抽出する。
4. **要求との対応付け**

   Concernを要求・品質シナリオ・制約に展開する。
5. **Viewpointの選択・定義**

   誰の何を説明するか、どのようなモデルを使用するかを定義する。
6. **Architecture Decision**

   代替案、評価基準、トレードオフを検討して決定する。
7. **Architecture Viewの作成**

   Viewpointに従い、必要なViewとView Componentを作成する。
8. **Correspondence・整合性確認**

   View間、要求間、設計要素間の対応と矛盾を確認する。
9. **Architecture Evaluation**

   Concern、品質要求、リスク、設計判断を評価する。
10. **承認・ベースライン化**

    レビュー結果、承認者、バージョンを記録する。
11. **実装・検証・維持**

    実装、テスト、変更管理を通してADを継続更新する。

### **11.2 各工程の入出力成果物**

| 工程            | 主な入力                | 主な出力                           |
| ------------- | ------------------- | ------------------------------ |
| 対象定義          | 構想・業務情報             | Architecture Scope             |
| Stakeholder分析 | 組織情報                | Stakeholder Register           |
| Concern分析     | Stakeholder情報       | Concern Catalog                |
| 要求分析          | Concern             | Architecture Requirements      |
| Viewpoint定義   | Concern・Stakeholder | Viewpoint Catalog              |
| 設計判断          | 要求・制約・代替案           | ADR                            |
| View作成        | Viewpoint・ADR       | Architecture Views             |
| 整合性確認         | Views・モデル           | Correspondence Register        |
| 評価            | AD・品質シナリオ           | Evaluation Report              |
| 承認            | AD・評価結果             | Approved Architecture Baseline |
| 維持            | 実装・変更要求             | Updated AD                     |

### **11.3 ConcernからArchitecture Viewを導出する方法**

例えば、Concern「大量データを高速に検索したい」が存在するとします。

**Concern**

大量データを高速に検索したい

**Quality Requirement**

95パーセンタイルで2秒以内に検索結果を返す

**Architecture Decision**

インデックス、キャッシュ、検索処理の分離を検討

**Architecture Viewpoint**

Performance Viewpoint

**Architecture View**

Performance Architecture View

**Model Kind**

Data Flow Diagram、Deployment Diagram、Performance Model

**Evaluation**

負荷試験、性能測定、ボトルネック分析

このようにConcernから設計・評価まで追跡できるようにすることが重要です。

## **12. 実際に作成すべきArchitecture Description**

実務で使えるArchitecture Descriptionの構成を提案します。

### **12.1 推奨ドキュメント構成**

以下は、42010の概念をarc42などの実践的な構成に統合した推奨構成です。

| No. | ドキュメント                      | 内容          |
| --- | --------------------------- | ----------- |
| 1   | Architecture Overview       | 全体概要・目的     |
| 2   | Architecture Scope          | 対象・境界・前提    |
| 3   | Stakeholder Register        | ステークホルダー    |
| 4   | Concern Catalog             | 関心事一覧       |
| 5   | Architecture Principles     | アーキテクチャ原則   |
| 6   | Architecture Constraints    | 技術・組織・法令制約  |
| 7   | Architecture Requirements   | アーキテクチャ要求   |
| 8   | Quality Attribute Scenarios | 品質シナリオ      |
| 9   | Viewpoint Catalog           | Viewpoint定義 |
| 10  | Model Kind Catalog          | モデル種類・記述規約  |
| 11  | Architecture Views          | 各種View      |
| 12  | Architecture Decisions      | ADR         |
| 13  | Correspondence Register     | 要素間対応       |
| 14  | Consistency Report          | 整合性検証       |
| 15  | Architecture Evaluation     | 評価結果        |
| 16  | Architecture Risks          | リスク         |
| 17  | Architecture Roadmap        | 将来の変更計画     |
| 18  | Architecture Glossary       | 用語集         |

これらをすべて独立ファイルにする必要はありません。

小規模システムでは統合し、大規模システムでは独立させる方法が適切です。

### **12.2 代表的なViewの具体的な構成**

ソフトウェア開発では、次のViewを基本候補とすることを推奨します。


**1. Context View**

![Notation | C4 model](images/TxCIB62WTro7mZ3FgmUNY7bHMFBLt8afbMsrvSNej9mnJRm7KZUCVEOhVmsza_CwNd9iQk5YqhLHvnETxt7oV2JQdC3swAkkXYNcA9x13mmfsckKQP9dy86HFPeAO3sC2EGt_6n22zJf3Fs1TOkbIsJej.jpg)

- システム境界
- 利用者
- 外部システム
- 外部インターフェース

**2. Logical / Functional View**

![10 Must-Have Diagram Architecture Software Tools for Streamlining Your Design Process](images/aknk3FKANpiiN_IWIjSii-VSgwa-opAoqpszZCSoZGLSPGeEtKgzkiaWdhybBgoVAKKHk5PDi-KUda2OTgMHPb_Jw5OuZuYUQ7_fpRRe82ATdaKTR5G-6cCbcVQhczz1En9IAEHC2Ws12G6vslsMK2WA1.jpg)

- 機能構造
- レイヤー
- コンポーネント
- 責務・依存関係

**3. Data View**

![In a database data model, would a flatter model be more efficient, or too risky? - Stack Overflow](images/ZG9NUnX5RovRGgHdNVT_rI0L3JrYxoEQ_rZ2Vv1wV4r1Sm88SgR2GDDtsv3CJJ2OwoiJe36A1pEnInZDLmCm_lSLlZu3Vf5RhtUbqccxwT0UaRkd7oBsrge_wJi8PnEoqh4-2U1zVv63NFzVL8V1666Im.jpg)

- データモデル
- ER図
- データ所有権
- データフロー・永続化

**4. Runtime / Behavior View**

![CS2103/T - UML](images/6_mZJQ83kAwz_petZKnXi3-NHdj2stGI2RW36facIOsjHu80Gul4TZlvqfIWOtYuKYwvHuDm7Opr1KL0340m-vG8gHt3UufMPLAQ4ORLoK3lxxqZSRXGui44n0zQxFoS-BVX1Ikgfwz0memdWda1So7G_.jpg)

- シーケンス
- 状態遷移
- 処理フロー
- 非同期処理・並行処理

**5. Deployment View**

![1. How to Deploy Your App - Fundamentals of Devops - Gruntwork](images/X4a9gEzwaBSr9DFAe9c005qZcX6xU114sAHzuz6qmBJZOMPGipjF22Ee8X6M0TLYuGBsqSmQxMja9Jb6SqwQl6HE51aQQ9glGbdhnkhg0-REWNBTBHmA8NMUlZdN0YFD_cCcDYsH128hozA4RmfQeLU88.jpg)

- 実行環境
- サーバー・コンテナ
- ネットワーク
- 配置関係・冗長化

**6. Security View**

![Threat modelling | draw.io](images/jOxqA3zbqszaxvfb6FHFfhyGS4IlnK4Ss3ValoR5DX-2dnfXopMo_K6-6cz5q3I9Z6k4ruSESxeSVnclENmXpxCTJlyJjwwoYZpxFkM5CBmBzSgpjxwMsc3s_6PrRgOx5JkrlDgKRCr13-EZhfP-AmAZU.jpg)

- 信頼境界
- 認証・認可
- 脅威
- セキュリティ制御

**7. Operations View**

![Monitoring & Observability Stack — Architecture Diagram | Diagrams.so](images/pA81UM1tN6Z6qgsPSuZhi-XMkAyFhZHqHUatHc9eoX8Azily3ZTFbiDfLyoa9DHym4uTqY_i3XN4skp8cfsNTailXHWwQkKojzPuzj7Re1lS3g1puQMXMFb_fPcuAnIKRSepWpOtardMaFOZjPaRFyIvT.jpg)

- 監視・ログ
- 障害対応
- バックアップ
- 復旧・保守

これらは必須Viewの固定リストではありません。対象システムのConcernに応じて選択・追加・統合します。

## **13. Architecture Descriptionの管理方法**

アーキテクチャ記述を長期的に活用するためには、文書の管理方法も重要です。

### **13.1 推奨フォルダ構成**

Markdownを人間向けの基本記述形式として採用し、図や機械可読モデルは必要に応じて別ファイルにします。

```
architecture/
├── README.md
├── architecture-overview.md
├── architecture-scope.md
│
├── stakeholders/
│   └── stakeholder-register.md
│
├── concerns/
│   ├── concern-catalog.md
│   └── concern-traceability.md
│
├── requirements/
│   ├── architecture-requirements.md
│   └── quality-attribute-scenarios.md
│
├── principles/
│   └── architecture-principles.md
│
├── constraints/
│   └── architecture-constraints.md
│
├── viewpoints/
│   ├── viewpoint-catalog.md
│   ├── business-viewpoint.md
│   ├── context-viewpoint.md
│   ├── logical-viewpoint.md
│   ├── data-viewpoint.md
│   ├── runtime-viewpoint.md
│   ├── deployment-viewpoint.md
│   ├── security-viewpoint.md
│   └── operations-viewpoint.md
│
├── views/
│   ├── business/
│   ├── context/
│   ├── logical/
│   ├── data/
│   ├── runtime/
│   ├── deployment/
│   ├── security/
│   └── operations/
│
├── model-kinds/
│   └── model-kind-catalog.md
│
├── decisions/
│   ├── README.md
│   └── ADR/
│
├── correspondences/
│   ├── correspondence-register.md
│   └── consistency-rules.md
│
├── evaluations/
│   ├── evaluation-plan.md
│   └── evaluation-reports/
│
├── risks/
│   └── architecture-risks.md
│
├── roadmap/
│   └── architecture-roadmap.md
│
└── glossary/
    └── architecture-glossary.md
```

### **13.2 成果物の管理原則**

推奨する管理原則は次のとおりです。

1. 各成果物に一意のIDを付与する。
2. 各成果物のバージョンを管理する。
3. 作成者・レビュー担当者・承認者を明確にする。
4. 設計判断の根拠を記録する。
5. 要求・Concern・View・実装間の対応を管理する。
6. 変更履歴をGitで管理する。
7. 承認済みArchitectureをベースライン化する。
8. 実装と設計記述の乖離を定期的に確認する。

### **13.3 YAML・JSON Schemaによる構造化**

大規模な開発やAIエージェントによる自動処理を考えるなら、Markdownだけに依存しないことを推奨します。

例えば、ConcernをYAMLで構造化します。

```
id: CON-001
name: Search Performance
description: >
  The system shall support fast searching
  of large datasets.

stakeholders:
  - STK-001
  - STK-003

related_requirements:
  - ARCH-REQ-001

related_viewpoints:
  - VP-PERFORMANCE
  - VP-DATA

priority: HIGH

status: APPROVED
```

ADRも構造化できます。

```
id: ADR-001
title: Select Data Access Architecture

status: ACCEPTED

context:
  - CON-001
  - CON-002

alternatives:
  - id: ALT-001
    name: Direct Database Access
  - id: ALT-002
    name: Repository Pattern

decision:
  selected: ALT-002

rationale:
  - Improved testability
  - Separation of concerns

related_views:
  - VIEW-LOGICAL-001

related_requirements:
  - ARCH-REQ-001
```

ここでは例示用の簡易スキーマを使用しています。実際の標準では、必須項目、型、参照整合性、列挙値などをJSON Schemaで定義することを推奨します。

## **14. アーキテクチャ設計のレビュー・チェックリスト**

42010を実務に定着させるには、レビュー基準を明文化することが有効です。

以下を標準的なチェックリストとして利用できます。

### **14.1 対象・ステークホルダー**

- Architectureの対象Entityが明確か。
- 対象範囲・境界が明確か。
- ステークホルダーが識別されているか。
- 各ステークホルダーのConcernが明確か。
- 重要なConcernに漏れがないか。

### **14.2 Viewpoint**

- Viewpointの目的が明確か。
- 対象Stakeholderが明確か。
- 対象Concernが明確か。
- 使用するModel Kindが定義されているか。
- 表記規約が定義されているか。
- 分析方法が明確か。
- 必要な情報が定義されているか。

### **14.3 View・View Component**

- Viewが対応するViewpointに従っているか。
- 対象Concernを適切に説明できているか。
- View Componentの意味が明確か。
- モデルの凡例・記述規約があるか。
- 抽象度が適切か。
- 情報の出典・根拠が確認できるか。

### **14.4 Architecture Decision**

- 重要なDecisionが記録されているか。
- 判断のContextが明確か。
- Alternativesを検討しているか。
- Trade-offを評価しているか。
- Rationaleが記録されているか。
- Decisionの影響範囲が明確か。
- 古いDecisionの状態が適切に管理されているか。

### **14.5 Correspondence・Consistency**

- 重要な要素間のCorrespondenceが記録されているか。
- Correspondence Ruleが明確か。
- View間の矛盾を確認しているか。
- 要求と設計の対応があるか。
- 設計と実装の対応があるか。
- 不整合がある場合は記録されているか。

### **14.6 Evaluation**

- Concernを満たせるか評価しているか。
- 品質要求が測定可能か。
- リスクが識別されているか。
- 代替案を比較しているか。
- 検証方法が定義されているか。
- 評価結果が記録されているか。
- 承認者と承認状態が明確か。

## **15. AIエージェントを利用したアーキテクチャ設計**

今後の開発では、42010をAIエージェントの設計・レビューにも活用できます。

特に、アーキテクチャ情報を構造化しておけば、AIが設計成果物の生成、変更、整合性検証を支援できます。

### **15.1 AIエージェントの役割分担**

| Agent                  | 主な役割                  |
| ---------------------- | --------------------- |
| Architecture Analyst   | Stakeholder・Concern分析 |
| Requirements Analyst   | アーキテクチャ要求の導出          |
| Architecture Designer  | アーキテクチャ案の作成           |
| Viewpoint Designer     | Viewpointの選択・定義       |
| Model Designer         | 各種モデル・図の作成            |
| ADR Analyst            | 設計判断・代替案の分析           |
| Consistency Checker    | View間の整合性検証           |
| Architecture Evaluator | 品質・リスク評価              |
| Documentation Agent    | ADの生成・更新              |
| Architecture Reviewer  | 標準・規約への適合レビュー         |

### **15.2 AIによる自動検証**

例えば、次のような検証を自動化できます。

| 検証対象           | 検証内容             |
| -------------- | ---------------- |
| Stakeholder    | 重要な関係者の不足        |
| Concern        | Concernの未対応      |
| Requirement    | 要求との対応漏れ         |
| Viewpoint      | Concernに対する視点の不足 |
| View           | Viewpointとの不整合   |
| ADR            | 判断根拠・代替案の不足      |
| Correspondence | 関連要素の参照漏れ        |
| Consistency    | 複数View間の矛盾       |
| Quality        | 品質要求に対する設計上の不足   |
| Implementation | 設計とソースコードの乖離     |

ただし、AIが作成した情報をそのまま正式なArchitectureとして承認するべきではありません。

特に、重要な設計判断、品質要求への適合性、セキュリティ上の判断は、人間による確認と承認を必要とするようにします。

### **15.3 AI向けの管理モデル**

以下の情報を共通の管理対象とすることを推奨します。

- Entity ID
- Stakeholder ID
- Concern ID
- Requirement ID
- Viewpoint ID
- View ID
- View Component ID
- Model Kind ID
- Architecture Decision ID
- Correspondence ID
- Evaluation ID

これらを共通の識別体系で管理すれば、AIエージェントが複数の成果物を横断して参照・更新できます。

# **16. 最終的な推奨アーキテクチャ標準体系**

ここまでの調査を踏まえて、実務で採用する標準体系を提案します。

## **16.1 推奨する規格の組み合わせ**

## **Architecture Engineering Standards**

中核規格

**ISO/IEC/IEEE 42010:2022**

Architecture Description

アーキテクチャの記述・構造・表現の基準

**ISO/IEC/IEEE 42020**

Architecture Processes

プロセス管理

**ISO/IEC/IEEE 42030**

Architecture Evaluation

アーキテクチャ評価

**ライフサイクルとの統合**

- ISO/IEC/IEEE 15288:2023
- ISO/IEC/IEEE 12207:2026
- ISO/IEC/IEEE 24748-1:2024
- ISO/IEC/IEEE 15289:2019

  **品質との統合**
- ISO/IEC 25010:2023
- ISO/IEC 25019:2023

  **実践手法・記述技術**
- arc42
- C4 Model
- UML
- SysML（必要に応じて）
- ArchiMate（企業アーキテクチャの場合）
- ADR
- ATAM

## **16.2 各規格の使い分け**

最も重要なのは、規格ごとに役割を分離することです。

| 知りたいこと            | 使用する規格・手法 |
| ----------------- | --------- |
| アーキテクチャをどう記述するか   | 42010     |
| アーキテクチャ活動をどう管理するか | 42020     |
| アーキテクチャをどう評価するか   | 42030     |
| システム開発全体をどう進めるか   | 15288     |
| ソフトウェア開発をどう進めるか   | 12207     |
| ライフサイクルをどう管理するか   | 24748-1   |
| 成果物をどう管理するか       | 15289     |
| 製品品質をどう定義するか      | 25010     |
| 利用時品質をどう定義するか     | 25019     |
| アーキテクチャ文書をどう整理するか | arc42     |
| 構造をどう図示するか        | C4 / UML  |
| 設計判断をどう記録するか      | ADR       |
| 設計のトレードオフをどう評価するか | ATAM      |

## **16.3 私の推奨する導入方針**

一度にすべての規格を導入するのではなく、次の順番で進めることを推奨します。

1. **第1段階：42010の概念を標準化**
   - Architecture Description
   - Entity of Interest
   - Stakeholder
   - Concern
   - Viewpoint
   - View
   - View Component
   - Model Kind
   - Architecture Decision
   - Correspondence

   まずは用語と情報モデルを統一します。
2. **第2段階：Architecture Descriptionのテンプレート化**
   - arc42を参考に文書構成を定義
   - Viewpoint Catalogを作成
   - Model Kind Catalogを作成
   - ADRテンプレートを作成
   - Concernと要求の対応を定義
3. **第3段階：設計プロセスを標準化**
   - 42020を参考に設計プロセスを定義
   - レビュー・承認プロセスを定義
   - 変更管理を定義
   - ベースライン管理を定義
4. **第4段階：品質評価を標準化**
   - 25010・25019を利用
   - 品質シナリオを作成
   - 42030を参考に評価方法を定義
   - リスク・トレードオフを管理
5. **第5段階：ライフサイクルへ統合**
   - 15288・12207との対応付け
   - 要求・設計・実装・テストのトレーサビリティ
   - アーキテクチャ変更管理
   - 運用・保守時の更新
6. **第6段階：AIによる支援・自動化**
   - YAML・JSON Schemaによる構造化
   - ID・参照関係の管理
   - 整合性検証の自動化
   - ADR生成支援
   - アーキテクチャレビュー支援

# **17. 参考資料・公式情報源**

規格の正確な要求事項を確認する際は、ISO・IEC・IEEEの正式版を一次資料としてください。無料のプレビューや解説資料だけでは、適合性判断に必要なすべての規定を確認できるとは限りません。

### **17.1 中核規格**

| 規格           | 公式資料                                                                                                                      |
| ------------ | ------------------------------------------------------------------------------------------------------------------------- |
| 42010:2022   | [ISO公式](https://www.iso.org/standard/74393.html?utm_source=chatgpt.com)                                                   |
| 42020:2019   | [ISO公式](https://www.iso.org/standard/68982.html?utm_source=chatgpt.com)                                                   |
| 42030:2019   | [ISO公式](https://www.iso.org/standard/73436.html?utm_source=chatgpt.com)                                                   |
| 15288:2023   | [ISO公式](https://www.iso.org/standard/81702.html?utm_source=chatgpt.com)                                                   |
| 12207:2026   | [ISO公式](https://www.iso.org/standard/90219.html?utm_source=chatgpt.com)                                                   |
| 24748-1:2024 | [ISO公式](https://www.iso.org/standard/84709.html?trk=article-ssr-frontend-pulse_little-text-block\&utm_source=chatgpt.com) |
| 15289:2019   | [ISO公式](https://www.iso.org/standard/74909.html?utm_source=chatgpt.com)                                                   |
| 25010:2023   | [ISO公式](https://www.iso.org/standard/78176.html?utm_source=chatgpt.com)                                                   |
| 25019:2023   | [ISO公式](https://www.iso.org/standard/78177.html?utm_source=chatgpt.com)                                                   |

### **17.2 アーキテクチャ関連**

- [TOGAF](https://www.opengroup.org/togaf?utm_source=chatgpt.com)
- [ArchiMate](https://www.opengroup.org/archimate-forum/archimate-overview?utm_source=chatgpt.com)
- [UML](https://www.omg.org/spec/UML/?utm_source=chatgpt.com)
- [SysML](https://www.omg.org/sysml/?utm_source=chatgpt.com)
- [C4 Model](https://c4model.com/?utm_source=chatgpt.com)
- [arc42](https://arc42.org/?utm_source=chatgpt.com)
- [DoDAF](https://dodcio.defense.gov/Library/DoD-Architecture-Framework/?utm_source=chatgpt.com)

# **18. 結論**

ISO/IEC/IEEE 42010を本当に使いこなすためには、単にアーキテクチャ図を作成したり、設計書のテンプレートを整備したりするだけでは不十分です。

重要なのは、次の関係を一貫して管理することです。

## **Architecture Engineeringの基本構造**

**Stakeholder**

誰が関心を持っているのか

**Concern**

何が重要なのか

**Architecture Requirements**

何を実現すべきなのか

**Architecture Decisions**

どのように実現するのか

**Viewpoints / Views / View Components**

どのように説明・表現するのか

**Architecture Evaluation**

適切なアーキテクチャなのか

**Implementation / Verification / Operation**

実装・検証・運用に反映されているか

各要素は双方向に関連し、変更に応じて継続的に更新される。

私が特に重要だと考えるのは、次の5点です。

1. **Concernを起点にすること。** 技術的な都合だけで設計を決めず、誰の何を解決するための設計なのかを明確にする。
2. **ViewpointとViewを分離すること。** 設計図を作るだけでなく、その図の目的・対象・記述ルールを定義する。
3. **Architecture DecisionとRationaleを残すこと。** 設計の結論だけではなく、選択理由・代替案・トレードオフを管理する。
4. **CorrespondenceとConsistencyを管理すること。** 複数の設計書やモデルが相互に矛盾しないようにする。
5. **ライフサイクルを通じて維持すること。** 設計書を作成して終わりにせず、実装・テスト・運用・変更と同期させる。

この5点を実現できれば、42010を単なるドキュメント規格ではなく、組織全体のアーキテクチャエンジニアリング基盤として活用できます。

## **19. ガイドラインの保存ファイル名**

この内容を開発標準リポジトリに保存する場合、次のファイル名を推奨します。

推奨

**iso-iec-ieee-42010-architecture-description-guideline.md**

ISO/IEC/IEEE 42010 Architecture Description Practical Guideline

Markdown / UTF-8

&#x20;ファイル名をコピー

### **関連ファイルの推奨構成**

今回のガイドラインを中心に、次のように分割して管理すると、将来の拡張が容易になります。

```
docs/
└── standards/
    └── architecture/
        ├── README.md
        │
        ├── iso-iec-ieee-42010-architecture-description-guideline.md
        ├── iso-iec-ieee-42020-architecture-processes-guideline.md
        ├── iso-iec-ieee-42030-architecture-evaluation-guideline.md
        │
        ├── architecture-viewpoint-standard.md
        ├── architecture-view-standard.md
        ├── architecture-modeling-standard.md
        ├── architecture-decision-record-standard.md
        ├── architecture-traceability-standard.md
        ├── architecture-review-standard.md
        │
        ├── templates/
        │   ├── architecture-description-template.md
        │   ├── viewpoint-template.md
        │   ├── architecture-view-template.md
        │   ├── adr-template.md
        │   └── architecture-evaluation-template.md
        │
        └── schemas/
            ├── stakeholder.schema.json
            ├── concern.schema.json
            ├── viewpoint.schema.json
            ├── architecture-view.schema.json
            └── adr.schema.json
```

**補足：** これは推奨する管理構成であり、ISOが指定するフォルダ構成ではありません。

また、42010・42020・42030を独立したガイドラインにしつつ、相互参照を持たせることで、アーキテクチャの記述・プロセス・評価を一体として管理できます。

特に、先に検討したISO/IEC/IEEE 12207の実践ガイドラインとも連携させることを推奨します。12207がソフトウェアライフサイクル全体を扱い、42010がアーキテクチャ記述を具体化する関係にできます。

**次の作業としては、このガイドラインを基礎に、42010準拠を目指した実際のViewpoint Catalog、ADRテンプレート、Architecture Descriptionテンプレートを具体的なMarkdown・YAML・JSON Schemaとして標準化するのが効果的です。**