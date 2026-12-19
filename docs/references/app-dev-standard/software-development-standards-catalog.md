# **ソフトウェア開発における設計標準・規約・ガイドラインの網羅的調査**

ソフトウェア開発の設計に関して、国際標準、業界標準、技術標準、設計原則、アーキテクチャ規約、ベストプラクティスなどを幅広く調査します。

重要なのは、単に設計手法を列挙するのではなく、**どの組織が策定したものか、何を標準化しているのか、どの開発工程で利用するのか、どの程度の規範性があるのか**を区別することです。

例えば、ISO/IEC 25010とSOLID、UML、C4 Model、OWASP ASVSは、いずれも設計に関係しますが、目的も位置付けも異なります。

## **1. 調査対象の分類**

次の領域に分けて整理します。

| 分類                | 対象                              |
| ----------------- | ------------------------------- |
| A. 国際標準・国家標準      | ISO、IEC、IEEE、JIS、NISTなど         |
| B. ソフトウェア開発プロセス   | 要件定義、設計、実装、テスト、保守               |
| C. ソフトウェアアーキテクチャ  | アーキテクチャ設計、構造、コンポーネント、依存関係       |
| D. ソフトウェア設計原則     | SOLID、DRY、KISS、YAGNI、GRASPなど    |
| E. モデリング・設計記法     | UML、SysML、BPMN、ER図、C4 Modelなど   |
| F. 詳細設計・実装設計      | クラス、メソッド、インターフェース、モジュール         |
| G. API・システム間連携    | REST、OpenAPI、AsyncAPI、GraphQLなど |
| H. データベース設計       | データモデリング、SQL、データ整合性、命名規約        |
| I. セキュリティ設計       | Secure by Design、OWASP、NISTなど   |
| J. 品質・非機能設計       | 性能、可用性、信頼性、保守性、拡張性              |
| K. コーディング・実装規約    | 命名、フォーマット、例外処理、コメントなど           |
| L. テスト設計          | テスト戦略、テストレベル、テスト技法              |
| M. クラウド・分散システム設計  | マイクロサービス、イベント駆動、クラウド設計          |
| N. ドキュメント・成果物     | 設計書、ADR、トレーサビリティ、仕様記述           |
| O. AI・生成AIを利用した開発 | AI向け設計規約、エージェント開発標準             |

また、最終的には以下の3つに区別します。

- **正式標準**：ISO、IEC、IEEE、OMG、IETFなどが策定・公開する規格。
- **デファクト標準**：業界や技術コミュニティで広く採用されている仕様・モデル。
- **設計原則・推奨プラクティス**：設計品質を高めるための原則やガイドライン。

## **2. 国際標準・公的標準**

最初に確認すべきなのは、ISO、IEC、IEEEが共同で策定するソフトウェア・システムエンジニアリング標準です。

特にISO/IEC/IEEE 42010は、アーキテクチャ設計書の構造や表現方法を規定するため、設計標準を整備する際の重要な基盤になります。アーキテクチャそのものを特定の方式に限定する規格ではありません。

[image](https://www.google.com/s2/favicons?domain=https://www.iso.org\&sz=32)

Architecture description+1



### **2.1 ソフトウェアライフサイクル・開発プロセス**

| 規格                 | 名称・対象                                           | 主な用途              |
| ------------------ | ----------------------------------------------- | ----------------- |
| ISO/IEC/IEEE 12207 | Software Life Cycle Processes                   | ソフトウェア開発ライフサイクル全般 |
| ISO/IEC/IEEE 15288 | System Life Cycle Processes                     | システムライフサイクル全般     |
| ISO/IEC/IEEE 29148 | Requirements Engineering                        | 要件定義・要求仕様         |
| ISO/IEC/IEEE 24748 | Life Cycle Management                           | ライフサイクル管理         |
| ISO/IEC/IEEE 15289 | Life Cycle Information Items                    | ライフサイクル成果物・情報項目   |
| ISO/IEC/IEEE 16326 | Project Management                              | プロジェクト管理          |
| ISO/IEC/IEEE 16085 | Risk Management                                 | リスク管理             |
| ISO/IEC/IEEE 15026 | Systems and Software Assurance                  | システム・ソフトウェア保証     |
| ISO/IEC/IEEE 26511 | Management of Information for Users             | ユーザー向け情報管理        |
| ISO/IEC/IEEE 26513 | Review and Test of Information for Users        | ユーザー向け情報のレビュー・テスト |
| ISO/IEC/IEEE 26514 | Design and Development of Information for Users | ユーザー向け情報の設計・開発    |

特に重要なのは次の3つです。

- 12207：開発・運用・保守などのライフサイクル全体。
- 15288：システム全体のライフサイクル。
- 29148：要求事項の品質、属性、管理、成果物。

12207は特定の開発方法論を強制するものではなく、各組織が開発方式に応じてプロセスを適用するための枠組みです。

[image](https://www.google.com/s2/favicons?domain=https://standards.ieee.org\&sz=32)

IEEE Standards Association+2



### **2.2 アーキテクチャ設計**

| 規格                 | 名称・対象                             | 主な用途                        |
| ------------------ | --------------------------------- | --------------------------- |
| ISO/IEC/IEEE 42010 | Architecture Description          | アーキテクチャ記述の構造・表現             |
| ISO/IEC/IEEE 42020 | Architecture Processes            | アーキテクチャのガバナンス・管理・評価・具体化プロセス |
| ISO/IEC/IEEE 42030 | Architecture Evaluation Framework | アーキテクチャ評価                   |
| ISO/IEC/IEEE 42040 | Architecture Reconstruction       | アーキテクチャ再構築に関連する規格群の確認対象     |
| ISO/IEC/IEEE 24748 | Life Cycle Management             | アーキテクチャを含むライフサイクル管理         |

この領域では、以下の3つを特に重視します。

1. 42010：どう記述するか。
2. 42020：どう設計・管理するか。
3. 42030：どう評価するか。

42020はアーキテクチャ関連プロセスを定義し、42030はアーキテクチャの目的適合性やステークホルダーの関心事項への対応などを評価するための枠組みです。

[image](https://www.google.com/s2/favicons?domain=https://standards.ieee.org\&sz=32)

IEEE Standards Association+1



### **2.3 ソフトウェア品質**

| 規格            | 名称・対象                                              | 主な用途               |
| ------------- | -------------------------------------------------- | ------------------ |
| ISO/IEC 25000 | SQuaRE                                             | ソフトウェア品質規格群        |
| ISO/IEC 25010 | Product Quality Model                              | ソフトウェア・システム製品品質モデル |
| ISO/IEC 25019 | Quality-in-use Model                               | 利用時品質モデル           |
| ISO/IEC 25020 | Quality Measurement Framework                      | 品質測定の枠組み           |
| ISO/IEC 25021 | Quality Measure Elements                           | 品質測定要素             |
| ISO/IEC 25022 | Measurement of Quality in Use                      | 利用時品質測定            |
| ISO/IEC 25023 | Measurement of System and Software Product Quality | 製品品質測定             |
| ISO/IEC 25024 | Measurement of Data Quality                        | データ品質測定            |
| ISO/IEC 25030 | Quality Requirements Framework                     | 品質要求事項             |
| ISO/IEC 25040 | Evaluation Framework                               | 品質評価               |
| ISO/IEC 25059 | Quality Model for AI Systems                       | AIシステム品質モデル        |
| ISO/IEC 5055  | Automated Source Code Quality Measures             | ソースコード品質の自動測定      |

ISO/IEC 25010は、設計段階で非機能要求を整理する際の重要な基準です。

また、ISO/IEC 5055はソースコードの信頼性、セキュリティ、性能効率、保守性などを評価するための規格です。

[image](https://www.google.com/s2/favicons?domain=https://quality.arc42.org\&sz=32)

arc42 Quality Model



### **2.4 ソフトウェアテスト・検証**

| 規格                   | 名称・対象                                                     | 主な用途       |
| -------------------- | --------------------------------------------------------- | ---------- |
| ISO/IEC/IEEE 29119-1 | Concepts and Definitions                                  | テストの概念・用語  |
| ISO/IEC/IEEE 29119-2 | Test Processes                                            | テストプロセス    |
| ISO/IEC/IEEE 29119-3 | Test Documentation                                        | テスト文書      |
| ISO/IEC/IEEE 29119-4 | Test Techniques                                           | テスト技法      |
| ISO/IEC/IEEE 29119-5 | Keyword-Driven Testing                                    | キーワード駆動テスト |
| IEEE 1012            | System, Software and Hardware Verification and Validation | 検証・妥当性確認   |
| ISO/IEC 330xx        | Process Assessment                                        | プロセスアセスメント |

ISO/IEC/IEEE 29119は、テストプロセス、テスト成果物、テスト技法を体系的に整理するために利用できます。

[image](https://www.google.com/s2/favicons?domain=https://standards.ieee.org\&sz=32)

IEEE Standards Association+1



## **3. アーキテクチャ設計のフレームワーク・方法論**

ここでは、正式な国際規格とは別に、企業や開発組織で広く採用されているフレームワークを整理します。

| 名称                   | 提供・策定主体                        | 主な対象                  |
| -------------------- | ------------------------------ | --------------------- |
| TOGAF                | The Open Group                 | エンタープライズアーキテクチャ       |
| ArchiMate            | The Open Group                 | エンタープライズアーキテクチャのモデリング |
| Zachman Framework    | Zachman International          | エンタープライズアーキテクチャの分類    |
| FEAF                 | 米国連邦政府                         | 政府組織のエンタープライズアーキテクチャ  |
| DoDAF                | 米国国防総省                         | 防衛システムアーキテクチャ         |
| MODAF                | 英国国防省                          | 防衛アーキテクチャ             |
| NAF                  | NATO                           | NATOシステムアーキテクチャ       |
| SABSA                | SABSA Institute                | セキュリティアーキテクチャ         |
| 4+1 View Model       | Philippe Kruchten              | ソフトウェアアーキテクチャの複数視点    |
| C4 Model             | Simon Brown                    | ソフトウェア構造の可視化          |
| arc42                | arc42 community                | アーキテクチャ設計書            |
| SEI Views and Beyond | Carnegie Mellon University SEI | アーキテクチャ文書化            |
| SAFe                 | Scaled Agile                   | 大規模アジャイル開発            |
| DOD 5000 series      | 米国国防総省                         | 防衛関連システム開発・調達         |

**設計成果物を体系化する目的なら、42010、C4 Model、arc42、4+1 View Modelの比較が特に重要です。**

それぞれ、標準としての要求事項、構造の可視化、設計書のテンプレート、複数視点による設計表現という異なる役割を持っています。

## **4. モデリング・設計記法の標準**

設計内容を図やモデルで表現するための標準です。特にOMGが策定する仕様は、形式的なモデル記法として重要です。

### **4.1 UML・システムモデリング**

| 名称    | 策定主体      | 用途                 |
| ----- | --------- | ------------------ |
| UML   | OMG       | ソフトウェア構造・振る舞いのモデル化 |
| SysML | OMG / ISO | システム全体のモデリング       |
| BPMN  | OMG       | 業務プロセス設計           |
| DMN   | OMG       | 業務判断・意思決定ルール       |
| CMMN  | OMG       | ケース管理・非定型業務        |
| SoaML | OMG       | サービス指向アーキテクチャ      |
| OCL   | OMG       | モデルの制約・不変条件        |
| MOF   | OMG       | メタモデリング            |
| XMI   | OMG       | モデル交換              |
| UPDM  | OMG       | 防衛アーキテクチャモデリング     |

UMLの仕様はOMGが正式に公開しています。BPMNも正式仕様があり、業務担当者と技術担当者の間でプロセスを共有するための標準記法です。

[image](https://www.google.com/s2/favicons?domain=https://www.omg.org\&sz=32)

omg.org+2



### **4.2 UMLの主要な図**

| 分類   | 図の名称                         | 設計対象                  |
| ---- | ---------------------------- | --------------------- |
| 構造   | Class Diagram                | クラス・属性・操作・関係          |
| 構造   | Object Diagram               | オブジェクトの状態・関係          |
| 構造   | Component Diagram            | コンポーネント・提供／要求インターフェース |
| 構造   | Package Diagram              | パッケージ構造・依存関係          |
| 構造   | Deployment Diagram           | 配置構造・実行環境             |
| 構造   | Composite Structure Diagram  | 内部構造・ポート・接続           |
| 振る舞い | Use Case Diagram             | ユーザー・外部システムとの機能関係     |
| 振る舞い | Activity Diagram             | 処理フロー・制御フロー           |
| 振る舞い | State Machine Diagram        | 状態・遷移                 |
| 振る舞い | Sequence Diagram             | オブジェクト間の時系列通信         |
| 振る舞い | Communication Diagram        | オブジェクト間の通信構造          |
| 振る舞い | Interaction Overview Diagram | 相互作用の概要               |
| 振る舞い | Timing Diagram               | 時間に依存する状態変化           |

### **4.3 その他のモデリング記法**

| 名称                               | 用途               |
| -------------------------------- | ---------------- |
| Entity Relationship Diagram（ERD） | データベース構造         |
| Crow's Foot Notation             | ERモデルの多重度・関係     |
| IDEF1X                           | データモデリング         |
| IDEF0                            | 機能・業務機能モデリング     |
| Data Flow Diagram（DFD）           | データの流れ           |
| Structure Chart                  | プログラム・モジュール構造    |
| Jackson Structured Programming   | 構造化プログラミング設計     |
| State Transition Diagram         | 状態遷移             |
| Petri Net                        | 並行処理・同期・資源管理     |
| Decision Table                   | 条件と処理結果の対応       |
| Decision Tree                    | 条件分岐             |
| Flowchart                        | 処理フロー            |
| Sequence Diagram（UML以外の簡易記法を含む）  | 時系列処理            |
| Mermaid                          | Markdownベースの図表記法 |
| PlantUML                         | テキストベースのUML図作成   |

### **4.4 ソフトウェアアーキテクチャの可視化モデル**

[The C4 model | software-architecture-models](https://images.openai.com/static-rsc-4/TK9qk9LKpB2uV5uS5RC2GJTCHodftULdyh7WjzKyqjJZQyXIJfvpz8rSdsKdeQVI1dxpEdKMOB6EyH-m-P3StljPaHMB1iVmzVFUnRdQrhJ1gOzTYvHByLokzWPOibUTVFtg3NSaq8eWUEN7eMjWrP91D1VbBruhiBErQcnjO7U?purpose=inline)

**C4 Model**

Context → Container → Component → Codeの階層でシステム構造を表現します。ソフトウェアの全体像から内部構造まで段階的に説明するのに適しています。

[arc42 Template - arc42](https://images.openai.com/static-rsc-4/SY8qmWkNpoQXLO8XfudSrsfXUv5tdlNgA3XMyFWmVtSLd07zZ1Mj3RlShvSp7Mk077cz6Ou16Gi-70HUM0tY7-y9PlsgMGLGoRnwVVfySH6P_YBB565_dX84UTfSiTOAXg7BGuARsyyHFgE12fPyAcJtsAv6O3FE_ZXSraM2cwM?purpose=inline)

**arc42**

アーキテクチャの目標、制約、コンテキスト、戦略、構成要素、実行時ビュー、配置、横断的概念、品質要求、リスクなどを記述するテンプレートです。

[4+1 view model of architecture. should you use it? | by Билигүн.Б (Програмч аав) | 2B +1% better 2day | Medium](https://images.openai.com/static-rsc-4/7qIMzhMaX-wm3VNuMrNgPECHgSsLkbDwDSrPCjI521DPrSwbwYh7yOYjb-IB0K3Qx77OVSVoRJJq006ZPEw5oDPE8twpSDGs7EMfkCLza4msuoeY0dTruw-pQuNNhXO4r-ykKRBLHCa-cxsvQPemGWN2ykZ4kiJu_2kIh3pOy-M?purpose=inline)

**4+1 View Model**

Logical、Process、Development、Physicalの4つの視点とScenariosでアーキテクチャを説明します。

## **5. ソフトウェア設計原則・設計思想**

これらはISOなどの正式規格ではありませんが、ソフトウェア設計の実務で広く知られ、参照されている原則です。

### **5.1 SOLID原則**

| 原則 | 正式名称                            | 意味            |
| -- | ------------------------------- | ------------- |
| S  | Single Responsibility Principle | 単一責任の原則       |
| O  | Open/Closed Principle           | 開放/閉鎖の原則      |
| L  | Liskov Substitution Principle   | リスコフの置換原則     |
| I  | Interface Segregation Principle | インターフェース分離の原則 |
| D  | Dependency Inversion Principle  | 依存性逆転の原則      |

### **5.2 基本的な設計原則**

| 原則                            | 意味                                                       |
| ----------------------------- | -------------------------------------------------------- |
| DRY                           | Don't Repeat Yourself：知識・ロジックの重複を避ける                     |
| KISS                          | Keep It Simple, Stupid：単純さを維持する                          |
| YAGNI                         | You Aren't Gonna Need It：必要になる前に実装しない                    |
| SoC                           | Separation of Concerns：関心事を分離する                          |
| PoLA                          | Principle of Least Astonishment：利用者を驚かせない                |
| POLP                          | Principle of Least Privilege：最小権限                        |
| LoD                           | Law of Demeter：オブジェクト間の過度な結合を避ける                         |
| CQS                           | Command Query Separation：更新と参照を分離する                      |
| CQRS                          | Command Query Responsibility Segregation：更新系と参照系の責務を分離する |
| OCP                           | Open/Closed Principle：拡張に開き、変更に閉じる                       |
| Fail Fast                     | 異常を早期に検出する                                               |
| Fail Safe                     | 異常時に安全な状態へ移行する                                           |
| Design by Contract            | 事前条件・事後条件・不変条件を明示する                                      |
| Defensive Programming         | 想定外の入力・状態に備える                                            |
| Composition over Inheritance  | 継承より合成を優先する                                              |
| Convention over Configuration | 慣例を活用して設定を減らす                                            |
| Principle of Least Knowledge  | 他のオブジェクトの内部事情への依存を抑える                                    |

### **5.3 オブジェクト指向設計の原則**

| 名称                   | 内容                       |
| -------------------- | ------------------------ |
| GRASP                | オブジェクトへの責任割り当ての原則        |
| Information Expert   | 必要な情報を持つオブジェクトに責任を割り当てる  |
| Creator              | 生成責任を適切なオブジェクトに割り当てる     |
| Controller           | システムイベントを受け付ける責任の配置      |
| Low Coupling         | 疎結合                      |
| High Cohesion        | 高凝集                      |
| Polymorphism         | 多態性による振る舞いの分離            |
| Pure Fabrication     | 技術的責任を担う人工的なオブジェクトの導入    |
| Indirection          | 間接化による依存関係の調整            |
| Protected Variations | 変化しやすい部分を安定したインターフェースで保護 |

### **5.4 関数型・宣言型設計の原則**

| 名称                                | 内容                   |
| --------------------------------- | -------------------- |
| Immutability                      | 不変データを優先する           |
| Pure Functions                    | 副作用のない関数             |
| Referential Transparency          | 式を評価結果で置き換えられる性質     |
| Higher-Order Functions            | 関数を引数・戻り値として扱う       |
| Functional Core, Imperative Shell | 純粋なロジックと副作用を分離する     |
| Declarative Programming           | 処理手順より結果・制約を記述する     |
| Type-Driven Design                | 型を利用して不正な状態を表現しにくくする |

### **5.5 設計パターン**

| 分類                     | 代表的なパターン                                                                                                              |
| ---------------------- | --------------------------------------------------------------------------------------------------------------------- |
| GoF Creational         | Factory Method、Abstract Factory、Builder、Prototype、Singleton                                                           |
| GoF Structural         | Adapter、Bridge、Composite、Decorator、Facade、Flyweight、Proxy                                                             |
| GoF Behavioral         | Chain of Responsibility、Command、Interpreter、Iterator、Mediator、Memento、Observer、State、Strategy、Template Method、Visitor |
| Enterprise Application | Repository、Unit of Work、Service Layer、Domain Model、Data Mapper、DTO                                                    |
| Integration            | Gateway、Anti-Corruption Layer、Message Bus、Publish/Subscribe                                                           |
| Distributed Systems    | Saga、Circuit Breaker、Bulkhead、Retry、Timeout、Idempotency、Outbox、CQRS、Event Sourcing                                    |
| Dependency Management  | Dependency Injection、Inversion of Control、Service Locator                                                             |
| UI / Presentation      | MVC、MVP、MVVM、MVI、Presentation Model                                                                                   |

### **5.6 ドメイン駆動設計（DDD）**

Domain-Driven Designは、業務ドメインを中心にソフトウェアを設計するアプローチです。

| 概念                    | 内容                |
| --------------------- | ----------------- |
| Ubiquitous Language   | ユビキタス言語           |
| Bounded Context       | 境界づけられたコンテキスト     |
| Context Map           | コンテキスト間の関係        |
| Entity                | 識別子を持つオブジェクト      |
| Value Object          | 値によって識別されるオブジェクト  |
| Aggregate             | 集約                |
| Aggregate Root        | 集約ルート             |
| Repository            | 集約の永続化・取得         |
| Domain Service        | ドメインサービス          |
| Application Service   | アプリケーションサービス      |
| Domain Event          | ドメインイベント          |
| Factory               | ドメインオブジェクトの生成     |
| Anti-Corruption Layer | 外部モデルからドメインを保護する層 |

DDDには、戦略的設計と戦術的設計の2つの大きな領域があります。業務分析からクラス設計まで一貫性を持たせるために利用できます。

## **6. アーキテクチャスタイル・システム構造**

| 名称                            | 主な設計思想             |
| ----------------------------- | ------------------ |
| Layered Architecture          | 階層化                |
| N-Tier Architecture           | 物理・論理階層の分離         |
| Clean Architecture            | 依存関係の内向き化          |
| Hexagonal Architecture        | Ports and Adapters |
| Onion Architecture            | ドメイン中心の依存構造        |
| Screaming Architecture        | システムの目的を構造に反映      |
| Modular Monolith              | モジュール境界を持つ単一デプロイ構造 |
| Microservices Architecture    | 独立したサービスへの分割       |
| Service-Oriented Architecture | サービス指向             |
| Event-Driven Architecture     | イベント駆動             |
| Serverless Architecture       | サーバー管理を抽象化         |
| Peer-to-Peer Architecture     | 対等なノード間連携          |
| Client-Server Architecture    | クライアント・サーバー分離      |
| Pipe and Filter               | 処理パイプライン           |
| Microkernel Architecture      | コアとプラグイン           |
| Space-Based Architecture      | 分散メモリ空間            |
| Broker Architecture           | 仲介機構による連携          |
| Blackboard Architecture       | 共有知識基盤             |
| CQRS Architecture             | 読み取り・書き込み分離        |
| Event Sourcing                | イベント履歴を正として状態を再構成  |

**注意点：** これらはすべてのシステムに適用するべき規格ではありません。アーキテクチャスタイルは、品質要求、業務特性、運用体制、チーム構造などに応じて選択する設計上の選択肢です。

## **7. API・システム間連携設計標準**

API設計は、独自規約を作るよりも、既存の公開仕様を採用することが望ましい領域です。

### **7.1 API仕様・インターフェース**

| 名称                    | 策定主体                    | 対象                |
| --------------------- | ----------------------- | ----------------- |
| OpenAPI Specification | OpenAPI Initiative      | REST / HTTP API   |
| AsyncAPI              | AsyncAPI Initiative     | 非同期API・イベント連携     |
| GraphQL               | GraphQL Foundation      | GraphQL API       |
| gRPC                  | CNCF                    | RPC               |
| Protocol Buffers      | Google                  | データ・メッセージ定義       |
| JSON Schema           | JSON Schema community   | JSONデータ構造・検証      |
| WSDL                  | W3C                     | SOAP Web Services |
| SOAP                  | W3C                     | Webサービス通信         |
| UDDI                  | OASIS                   | Webサービス登録・検索      |
| OData                 | OASIS                   | RESTfulデータアクセス    |
| CloudEvents           | CNCF                    | イベント形式の共通化        |
| JSON-RPC              | Community specification | JSONベースRPC        |
| XML-RPC               | Community specification | XMLベースRPC         |
| WebSocket             | IETF                    | 双方向通信             |
| MQTT                  | OASIS                   | IoT・メッセージング       |
| AMQP                  | OASIS                   | メッセージング           |
| STOMP                 | Community specification | メッセージング           |

OpenAPIはHTTP APIの機械可読なインターフェース記述仕様で、ドキュメント生成、コード生成、テストなどに利用できます。2026年12月時点で公式サイトに掲載されている最新バージョンは3.2.1です。

[image](https://www.google.com/s2/favicons?domain=https://spec.openapis.org\&sz=32)

OpenAPI Initiative Publications+1



AsyncAPIはイベント駆動型アーキテクチャにおける非同期インターフェースの記述に適しています。

[image](https://www.google.com/s2/favicons?domain=https://www.asyncapi.com\&sz=32)

AsyncAPI Initiative for event-driven APIs



### **7.2 IETF・HTTP関連仕様**

| 規格       | 内容                                       |
| -------- | ---------------------------------------- |
| RFC 9110 | HTTP Semantics                           |
| RFC 9111 | HTTP Caching                             |
| RFC 9112 | HTTP/1.1                                 |
| RFC 9113 | HTTP/2                                   |
| RFC 9114 | HTTP/3                                   |
| RFC 8446 | TLS 1.3                                  |
| RFC 9457 | Problem Details for HTTP APIs            |
| RFC 3986 | URI                                      |
| RFC 8259 | JSON                                     |
| RFC 3339 | Internet Date/Time Format                |
| RFC 7519 | JSON Web Token（JWT）                      |
| RFC 6749 | OAuth 2.0                                |
| RFC 7636 | PKCE                                     |
| RFC 9700 | OAuth 2.0 Security Best Current Practice |
| RFC 9116 | security.txt                             |
| RFC 2119 | RFCにおける規範的キーワード                          |
| RFC 8174 | RFC 2119キーワードの解釈補足                       |

特にRFC 9457は、APIのエラーレスポンス形式を統一する際に有用です。RFC 7807を置き換えた仕様です。

[image](https://www.google.com/s2/favicons?domain=https://www.rfc-editor.org\&sz=32)

RFCエディタ



### **7.3 API設計で標準化すべき項目**

- URL・リソース命名規約
- HTTPメソッドの使用規約
- HTTPステータスコード
- リクエスト・レスポンス構造
- データ型・フォーマット
- 入力検証
- ページネーション
- フィルタリング・ソート
- エラーコード・エラー応答
- 認証・認可
- APIバージョニング
- 冪等性
- タイムアウト・リトライ
- レート制限
- トレーサビリティ
- 後方互換性
- 廃止・移行方針
- APIドキュメント

## **8. データベース・データ設計標準**

### **8.1 データモデリング・データ管理**

| 規格・手法                               | 対象                                       |
| ----------------------------------- | ---------------------------------------- |
| ISO/IEC 9075                        | SQL言語                                    |
| ISO/IEC 11179                       | Metadata Registries                      |
| ISO 8000                            | Data Quality                             |
| ISO/IEC 20922                       | MQTT関連のデータ交換仕様                           |
| ISO/IEC 2382                        | IT用語                                     |
| ISO/IEC 19763                       | Metamodel Framework for Interoperability |
| ISO/IEC 19505                       | UML                                      |
| ISO/IEC 19514                       | SysML                                    |
| ANSI/SPARC 3-Schema Architecture    | データベースの3層スキーマモデル                         |
| Relational Model                    | 関係モデル                                    |
| Entity Relationship Model           | ERモデル                                    |
| Data Vault 2.0                      | データウェアハウス設計                              |
| Kimball Dimensional Modeling        | ディメンショナルモデリング                            |
| Inmon Corporate Information Factory | エンタープライズデータウェアハウス                        |

### **8.2 データベース設計原則・技法**

| 項目                     | 内容              |
| ---------------------- | --------------- |
| 第1正規形（1NF）             | 繰り返し項目などを排除     |
| 第2正規形（2NF）             | 部分関数従属を排除       |
| 第3正規形（3NF）             | 推移的関数従属を排除      |
| BCNF                   | ボイス・コッド正規形      |
| 第4正規形（4NF）             | 多値従属への対応        |
| 第5正規形（5NF）             | 結合従属性への対応       |
| Denormalization        | 意図的な非正規化        |
| Referential Integrity  | 参照整合性           |
| Entity Integrity       | エンティティ整合性       |
| Domain Integrity       | ドメイン整合性         |
| Transaction Management | トランザクション管理      |
| ACID                   | 原子性・一貫性・独立性・永続性 |
| Isolation Levels       | トランザクション分離レベル   |
| Optimistic Locking     | 楽観的排他制御         |
| Pessimistic Locking    | 悲観的排他制御         |

### **8.3 データベース命名・構造規約**

設計標準として定義する代表的な項目です。

- テーブル命名
- カラム命名
- 主キー命名
- 外部キー命名
- インデックス命名
- 制約命名
- シーケンス命名
- ビュー命名
- ストアドプロシージャ命名
- トリガー命名
- データ型の選定
- NULLの取り扱い
- 日時・タイムゾーンの扱い
- 金額・小数精度
- 論理削除・物理削除
- 監査項目
- 作成者・更新者
- 作成日時・更新日時
- バージョン管理・楽観的ロック
- マイグレーション規約
- インデックス設計
- パーティショニング
- シャーディング
- バックアップ・リカバリー

### **8.4 データベース製品別の設計ガイドライン**

| 製品                   | 主な参照対象                                            |
| -------------------- | ------------------------------------------------- |
| PostgreSQL           | PostgreSQL Documentation                          |
| MySQL                | MySQL Reference Manual                            |
| Microsoft SQL Server | Microsoft SQL Server Documentation                |
| Oracle Database      | Oracle Database Concepts / SQL Language Reference |
| SQLite               | SQLite Documentation                              |
| IBM Db2              | IBM Db2 Documentation                             |

ここでは、SQL標準と製品固有仕様を分離することが重要です。

## **9. セキュリティ・プライバシー設計標準**

この領域は、設計段階から組み込む必要があります。

### **9.1 ISO・IEC・NIST**

| 規格                           | 名称・対象                                 |
| ---------------------------- | ------------------------------------- |
| ISO/IEC 27001                | 情報セキュリティマネジメントシステム                    |
| ISO/IEC 27002                | 情報セキュリティ管理策                           |
| ISO/IEC 27017                | クラウドセキュリティ管理策                         |
| ISO/IEC 27018                | パブリッククラウドにおける個人情報保護                   |
| ISO/IEC 27034                | Application Security                  |
| ISO/IEC 27701                | Privacy Information Management        |
| ISO/IEC 29100                | Privacy Framework                     |
| ISO/IEC 29134                | Privacy Impact Assessment             |
| ISO/IEC 15408                | Common Criteria                       |
| ISO/IEC 18045                | Common Criteria評価方法                   |
| ISO/IEC 24760                | Identity Management                   |
| NIST SP 800-53               | Security and Privacy Controls         |
| NIST SP 800-63               | Digital Identity Guidelines           |
| NIST SP 800-160              | Systems Security Engineering          |
| NIST SP 800-218              | Secure Software Development Framework |
| NIST Cybersecurity Framework | サイバーセキュリティリスク管理                       |
| NIST Privacy Framework       | プライバシーリスク管理                           |

ISO/IEC 27001は組織の情報セキュリティマネジメント、ISO/IEC 29100は個人情報を取り扱うシステムのプライバシー設計に関係します。

[image](https://www.google.com/s2/favicons?domain=https://www.iso.org\&sz=32)

Information security management systems+1



NIST SP 800-160は、システムライフサイクルを通じたセキュリティエンジニアリングを扱います。

[image](https://www.google.com/s2/favicons?domain=https://csrc.nist.gov\&sz=32)

NIST Computer Security Resource Center



### **9.2 OWASP**

| 名称                               | 主な用途                |
| -------------------------------- | ------------------- |
| OWASP ASVS                       | アプリケーションセキュリティ要求・検証 |
| OWASP Top 10                     | Webアプリケーションの主要リスク   |
| OWASP API Security Top 10        | APIセキュリティ           |
| OWASP SAMM                       | セキュア開発プロセスの成熟度      |
| OWASP MASVS                      | モバイルアプリのセキュリティ      |
| OWASP MASTG                      | モバイルアプリのセキュリティテスト   |
| OWASP Cheat Sheet Series         | 実装・設計ガイド            |
| OWASP Threat Dragon              | 脅威モデリング             |
| OWASP Web Security Testing Guide | セキュリティテスト           |

2026年12月時点で、ASVSの最新安定版は5.0.0（2025年5月公開）です。ASVSは設計・開発・テストに使えるセキュリティ要求の基準です。

[image](https://www.google.com/s2/favicons?domain=https://asvs.owasp.org\&sz=32)

OWASP Application Security Verification Standard+1



SAMMは組織のセキュア開発能力を評価・改善するための成熟度モデルです。

[image](https://www.google.com/s2/favicons?domain=https://owaspsamm.org\&sz=32)

OWASP SAMM+1



### **9.3 セキュリティ設計原則**

| 原則                       | 内容                |
| ------------------------ | ----------------- |
| Secure by Design         | 設計段階からセキュリティを組み込む |
| Secure by Default        | 安全な設定を初期値とする      |
| Privacy by Design        | 設計段階からプライバシーを組み込む |
| Defense in Depth         | 多層防御              |
| Least Privilege          | 最小権限              |
| Zero Trust               | 暗黙の信頼を前提としない      |
| Fail Securely            | 異常時に安全な状態を維持      |
| Complete Mediation       | アクセスの都度、認可を確認     |
| Separation of Duties     | 職務分離              |
| Threat Modeling          | 脅威モデリング           |
| Attack Surface Reduction | 攻撃対象領域の縮小         |
| Input Validation         | 入力検証              |
| Output Encoding          | 出力エンコード           |
| Secrets Management       | 秘密情報管理            |
| Cryptographic Agility    | 暗号方式の変更可能性        |

### **9.4 脅威モデリング手法**

- STRIDE
- DREAD
- PASTA
- LINDDUN
- Attack Trees
- Attack Graphs
- MITRE ATT&CK
- MITRE ATLAS（AIシステムの脅威）
- Cyber Kill Chain

### **9.5 セキュアコーディング規約**

| 名称                                   | 対象           |
| ------------------------------------ | ------------ |
| CERT C Coding Standard               | C            |
| CERT C++ Coding Standard             | C++          |
| CERT Oracle Coding Standard for Java | Java         |
| MISRA C                              | C            |
| MISRA C++                            | C++          |
| AUTOSAR C++ Coding Guidelines        | 自動車向けC++     |
| SEI Secure Coding                    | セキュアコーディング全般 |
| CWE                                  | ソフトウェアの弱点分類  |
| CAPEC                                | 攻撃パターン分類     |
| CVE                                  | 公開された脆弱性識別子  |
| CVSS                                 | 脆弱性の深刻度評価    |

NIST SSDFは、既存の開発ライフサイクルにセキュリティ活動を組み込むための実践的な枠組みです。なお、2026年12月時点ではSP 800-218 Rev.1のVersion 1.2はドラフトとして掲載されており、確定版のVersion 1.1と区別する必要があります。

[image](https://www.google.com/s2/favicons?domain=https://csrc.nist.gov\&sz=32)

NIST Computer Security Resource Center+1



## **10. 非機能要求・品質属性・性能設計**

### **10.1 品質属性**

| 品質属性                   | 内容           |
| ---------------------- | ------------ |
| Functional Suitability | 機能適合性        |
| Performance Efficiency | 性能効率性        |
| Compatibility          | 互換性          |
| Usability              | 使用性          |
| Reliability            | 信頼性          |
| Security               | セキュリティ       |
| Maintainability        | 保守性          |
| Portability            | 移植性          |
| Safety                 | 安全性          |
| Scalability            | 拡張性・スケーラビリティ |
| Availability           | 可用性          |
| Resilience             | 回復力          |
| Observability          | 可観測性         |
| Testability            | テスト容易性       |
| Deployability          | デプロイ容易性      |
| Interoperability       | 相互運用性        |
| Recoverability         | 復旧性          |

ISO/IEC 25010の品質モデルは、これらの品質要求を体系的に整理するための主要な参照先です。なお、上記には25010以外の品質属性も含まれます。

### **10.2 性能・可用性設計**

| 手法・規約                | 内容                       |
| -------------------- | ------------------------ |
| SLI                  | Service Level Indicator  |
| SLO                  | Service Level Objective  |
| SLA                  | Service Level Agreement  |
| Error Budget         | 許容するサービス品質の劣化枠           |
| Capacity Planning    | 容量計画                     |
| Load Testing         | 負荷試験                     |
| Stress Testing       | 限界負荷試験                   |
| Soak Testing         | 長時間負荷試験                  |
| Scalability Testing  | 拡張性試験                    |
| Performance Budget   | 性能予算                     |
| Latency Budget       | 遅延予算                     |
| Graceful Degradation | 機能縮退                     |
| Fault Tolerance      | 耐障害性                     |
| High Availability    | 高可用性                     |
| Disaster Recovery    | 災害復旧                     |
| RTO                  | Recovery Time Objective  |
| RPO                  | Recovery Point Objective |

### **10.3 信頼性設計**

- Retry with Backoff
- Exponential Backoff
- Circuit Breaker
- Bulkhead
- Timeout
- Rate Limiting
- Load Shedding
- Health Check
- Heartbeat
- Failover
- Redundancy
- Replication
- Idempotency
- Dead Letter Queue
- Saga Pattern
- Transactional Outbox
- Compensating Transaction

## **11. クラウド・分散システム設計標準**

### **11.1 クラウドアーキテクチャ**

| 名称                                  | 提供主体         | 対象                |
| ----------------------------------- | ------------ | ----------------- |
| AWS Well-Architected Framework      | AWS          | AWSシステム設計         |
| Azure Well-Architected Framework    | Microsoft    | Azureシステム設計       |
| Google Cloud Architecture Framework | Google Cloud | GCPシステム設計         |
| CNCF Cloud Native Definition        | CNCF         | クラウドネイティブの概念      |
| Twelve-Factor App                   | Heroku由来     | SaaS・クラウドアプリケーション |
| Cloud Adoption Framework            | 各クラウド事業者     | クラウド移行・導入         |

### **11.2 コンテナ・オーケストレーション**

| 名称                             | 主な用途              |
| ------------------------------ | ----------------- |
| OCI Image Specification        | コンテナイメージ形式        |
| OCI Runtime Specification      | コンテナ実行環境          |
| OCI Distribution Specification | イメージ配布            |
| Kubernetes API Conventions     | Kubernetes API設計  |
| Kubernetes Operator Pattern    | 運用自動化             |
| Helm Best Practices            | Kubernetesパッケージ設計 |
| Cloud Native Buildpacks        | アプリケーションのコンテナ化    |
| OpenTelemetry                  | テレメトリー・観測データ      |
| Prometheus Exposition Format   | メトリクス公開形式         |

### **11.3 分散システム設計**

| 原則・モデル                  | 内容                    |
| ----------------------- | --------------------- |
| CAP Theorem             | 一貫性・可用性・分断耐性の関係       |
| PACELC                  | 分断時・通常時の一貫性と遅延のトレードオフ |
| Eventual Consistency    | 結果整合性                 |
| Strong Consistency      | 強い一貫性                 |
| Distributed Transaction | 分散トランザクション            |
| Saga Pattern            | 分散処理のトランザクション管理       |
| Event Sourcing          | イベント履歴による状態管理         |
| CQRS                    | コマンドとクエリの分離           |
| Domain Events           | ドメインイベント              |
| Outbox Pattern          | イベント発行の整合性確保          |
| Idempotent Consumer     | 重複メッセージへの対応           |
| Backpressure            | 処理負荷の伝播・制御            |
| Bulkhead                | 障害・負荷の分離              |
| Leader Election         | リーダー選出                |
| Consensus Algorithms    | 合意形成                  |
| Distributed Lock        | 分散ロック                 |
| Service Discovery       | サービス発見                |
| API Gateway             | APIの入口の集約             |
| Service Mesh            | サービス間通信の制御            |

## **12. プログラミング言語別コーディング・設計規約**

言語別には、公式ドキュメントの設計ガイドラインと、業界で広く採用されているスタイルガイドを参照するのが基本です。

| 言語           | 主要な参照標準・ガイドライン                                                     |
| ------------ | ------------------------------------------------------------------ |
| Python       | PEP 8、PEP 257、PEP 484、PEP 544                                      |
| Java         | Oracle Java Documentation、Google Java Style Guide                  |
| JavaScript   | ECMAScript、Airbnb JavaScript Style Guide、StandardJS                |
| TypeScript   | TypeScript Handbook、typescript-eslint                              |
| C            | ISO/IEC 9899、MISRA C、CERT C                                        |
| C++          | ISO/IEC 14882、C++ Core Guidelines、Google C++ Style Guide、MISRA C++ |
| C#           | ECMA-334、Microsoft .NET Design Guidelines、C# Coding Conventions    |
| Go           | Effective Go、Go Code Review Comments、Go Style Guide                |
| Rust         | The Rust API Guidelines、Rust Style Guide、Clippy                    |
| PHP          | PSR-1、PSR-12、PSR-4、PHP-FIG                                         |
| Kotlin       | Kotlin Coding Conventions、Kotlin API Guidelines                    |
| Swift        | Swift API Design Guidelines、Swift.org                              |
| Ruby         | Ruby Style Guide、RuboCop                                           |
| Dart         | Effective Dart、Dart Style Guide                                    |
| COBOL        | ISO/IEC 1989、企業・業界別COBOL規約                                         |
| Visual Basic | Microsoft Visual Basic Coding Conventions                          |
| VB.NET       | Microsoft .NET Design Guidelines、Visual Basic Coding Conventions   |

### **12.1 共通の設計・コーディング規約**

言語が変わっても共通化できる項目があります。

**命名**

- Namespace
- Package
- Module
- Class
- Interface
- Method / Function
- Property
- Field
- Variable
- Constant
- Enum
- Event
- Exception
- Type Parameter

**コード構造**

- ファイル構成
- ディレクトリ構成
- モジュール分割
- クラス分割
- メソッド分割
- アクセス修飾子
- スコープ
- 可視性
- 依存関係
- インターフェース設計

**処理設計**

- 引数・戻り値
- 例外処理
- Null / Optional
- 非同期処理
- 並行処理
- リソース管理
- ログ出力
- 入力検証
- 境界値処理
- 状態管理
- 不変条件

**品質**

- コード複雑度
- メソッドサイズ
- クラスサイズ
- 重複コード
- 循環依存
- 静的解析
- コメント・ドキュメント
- テスト容易性

GoogleのC++ Style Guideのように、単なる書式だけでなく、言語機能の使用方法や保守性まで扱うスタイルガイドもあります。

[image](https://www.google.com/s2/favicons?domain=https://google.github.io\&sz=32)

Google Style Guides+1



## **13. UI・UX・アクセシビリティ設計標準**

| 規格・ガイドライン                          | 対象                                   |
| ---------------------------------- | ------------------------------------ |
| ISO 9241                           | 人間中心設計・人間とシステムのインタラクション              |
| ISO 9241-11                        | Usability                            |
| ISO 9241-110                       | Interaction Principles               |
| ISO 9241-210                       | Human-Centred Design                 |
| ISO 9241-171                       | Software Accessibility               |
| ISO/IEC 25010                      | 使用性などの製品品質                           |
| ISO/IEC 40500                      | WCAGの国際標準化                           |
| WCAG 2.2                           | Web Content Accessibility Guidelines |
| WAI-ARIA                           | Webアクセシビリティのセマンティクス                  |
| WAI-ARIA Authoring Practices Guide | アクセシブルなUIパターン                        |
| EN 301 549                         | ICTアクセシビリティ要求                        |
| Material Design                    | GoogleのUI設計体系                        |
| Human Interface Guidelines         | AppleのUI設計ガイド                        |
| Fluent Design System               | MicrosoftのUI設計体系                     |
| Carbon Design System               | IBMのUI設計体系                           |
| GOV.UK Design System               | 英国政府のUI設計体系                          |
| USWDS                              | 米国政府のWebデザイン体系                       |

設計標準として、以下を定義できます。

- 画面レイアウト
- ナビゲーション
- 入力フォーム
- バリデーション
- エラーメッセージ
- ダイアログ
- 一覧・詳細・編集画面
- キーボード操作
- フォーカス制御
- 色・コントラスト
- スクリーンリーダー対応
- レスポンシブデザイン
- 国際化・多言語化
- 日付・時刻・数値の表示
- ユーザー操作の一貫性

## **14. 設計書・ドキュメント・設計判断の標準**

設計を実装に結びつけ、保守できるようにするための領域です。

| 名称                         | 対象                            |
| -------------------------- | ----------------------------- |
| ISO/IEC/IEEE 42010         | アーキテクチャ記述                     |
| ISO/IEC/IEEE 15289         | ライフサイクル情報項目                   |
| ISO/IEC/IEEE 26514         | ユーザー向け情報の設計・開発                |
| ISO/IEC/IEEE 29148         | 要件・要求事項の記述                    |
| IEEE 1016                  | Software Design Descriptions  |
| arc42                      | アーキテクチャ文書テンプレート               |
| ADR                        | Architecture Decision Records |
| RFC-style Design Documents | 設計提案・レビュー文書                   |
| C4 Model                   | アーキテクチャ図                      |
| UML                        | ソフトウェア設計モデル                   |
| Mermaid                    | テキストベース図表                     |
| PlantUML                   | テキストベースUML                    |
| Markdown                   | 文書記述                          |
| AsciiDoc                   | 技術文書                          |
| OpenAPI                    | API仕様書                        |
| AsyncAPI                   | イベントAPI仕様書                    |
| JSON Schema                | 構造化データ仕様                      |

### **14.1 ADR（Architecture Decision Records）**

アーキテクチャ上の重要な決定を記録する手法です。

代表的なテンプレート項目は次のとおりです。

1. ADR ID
2. Title
3. Status
4. Context
5. Decision Drivers
6. Considered Options
7. Decision
8. Consequences
9. Related Decisions
10. References

ADRは、設計結果だけでなく、なぜその設計を選択したかを残すために役立ちます。

### **14.2 設計成果物のトレーサビリティ**

設計成果物を次のように関連付ける考え方です。

```
Business Requirements
        |
        v
Functional / Non-functional Requirements
        |
        v
Use Cases / Business Rules
        |
        v
Architecture Design
        |
        v
Architecture Decision Records
        |
        v
Detailed Design
        |
        v
API / Data / UI / Process Design
        |
        v
Implementation
        |
        v
Test Cases
        |
        v
Test Results
```

要求から設計、実装、テストまでの対応関係を維持することで、変更影響分析や網羅性評価が可能になります。

## **15. 日本国内で参照すべき標準・ガイドライン**

日本でソフトウェア開発標準を整備する場合、JIS規格やIPAの資料も重要です。

### **15.1 JIS規格**

| 規格              | 名称                | 対応・用途              |
| --------------- | ----------------- | ------------------ |
| JIS X 0160:2021 | ソフトウェアライフサイクルプロセス | ISO/IEC/IEEE 12207 |
| JIS X 0170:2025 | システムライフサイクルプロセス   | ISO/IEC/IEEE 15288 |
| JIS X 0166:2021 | 要求エンジニアリング        | ISO/IEC/IEEE 29148 |
| JIS Q 27001     | 情報セキュリティマネジメント    | ISO/IEC 27001      |
| JIS X 8341シリーズ  | 高齢者・障害者等配慮設計指針    | アクセシビリティ           |

特にJIS X 0160、X 0170、X 0166は、国内の開発標準の基礎として検討する価値があります。IPAも国際規格SLCPとJIS対応規格を案内しています。

[image](https://www.google.com/s2/favicons?domain=https://www.ipa.go.jp\&sz=32)

IPA 独立行政法人 情報処理推進機構+3



### **15.2 IPAの開発関連資料**

| 資料・体系                  | 主な対象            |
| ---------------------- | --------------- |
| 共通フレーム2013             | ソフトウェア開発ライフサイクル |
| ソフトウェア品質説明のための制度ガイドライン | 品質の可視化          |
| ソフトウェア品質モデル            | 品質属性            |
| 非機能要求グレード              | 非機能要求の整理        |
| iCD（iコンピテンシ ディクショナリ）   | IT人材のタスク・スキル    |
| SECの組込みソフトウェア関連資料      | 組込み設計・開発        |
| DX推進指標                 | DX推進状況          |
| 情報セキュリティ関連ガイドライン       | セキュリティ設計・運用     |

参照先：

- [IPA（情報処理推進機構）](https://www.ipa.go.jp/?utm_source=chatgpt.com)
- [IPA：システム＆ソフトウェアのライフサイクル・プロセス](https://www.ipa.go.jp/digital/kaihatsu/slcp/index.html?utm_source=chatgpt.com)
- [IPA：デジタル関連資料](https://www.ipa.go.jp/digital/?utm_source=chatgpt.com)

## **16. AI・生成AI・AIエージェントシステムの設計標準**

AIを利用するソフトウェアやAIエージェント自体を開発する場合は、従来のソフトウェア設計標準に加えて、AI特有のライフサイクル・リスク管理が必要です。

| 規格・体系                                 | 内容                                |
| ------------------------------------- | --------------------------------- |
| ISO/IEC 42001                         | AI Management System              |
| ISO/IEC 22989                         | AI Concepts and Terminology       |
| ISO/IEC 23053                         | AI systems using machine learning |
| ISO/IEC 23894                         | AI Risk Management                |
| ISO/IEC 5338                          | AI System Life Cycle Processes    |
| ISO/IEC 25059                         | AI System Quality Model           |
| NIST AI RMF                           | AI Risk Management Framework      |
| NIST AI RMF Generative AI Profile     | 生成AIのリスク管理                        |
| NIST SSDF                             | セキュアソフトウェア開発                      |
| NIST SP 800-218A                      | 生成AI・基盤モデル開発のセキュリティ実践             |
| OWASP Top 10 for LLM Applications     | LLMアプリケーションのリスク                   |
| OWASP Top 10 for Agentic Applications | AIエージェント特有のリスク                    |

ISO/IEC 5338はAIシステムのライフサイクルプロセスを定義し、従来の12207・15288を基礎にAI固有のプロセスを加えています。

[image](https://www.google.com/s2/favicons?domain=https://www.iso.org\&sz=32)

AI system life cycle processes+1



### **16.1 AIシステムで追加すべき設計領域**

- モデル選定・モデルバージョン管理
- プロンプト設計
- コンテキスト管理
- RAG・Knowledge Base設計
- Embedding設計
- Vector Database設計
- Tool Calling設計
- Agent設計
- Multi-Agent設計
- Agent間通信
- Human-in-the-Loop
- AIによる自律実行の制限
- 権限・認証・認可
- AI出力の検証
- AI出力の信頼度・根拠管理
- Hallucination対策
- Guardrails
- Prompt Injection対策
- データ漏洩対策
- モデル評価
- プロンプト評価
- AIの監査ログ
- AIの再現性
- コスト・トークン管理
- AIシステムの継続的評価

# **17. 全体を俯瞰した標準体系**

ここまでの内容を、開発工程と設計対象の関係で整理します。

## **Software Engineering Standards Map**

ソフトウェア開発に適用する標準・規約の体系

**1. Governance & Lifecycle**

ISO 12207 / ISO 15288 / ISO 29148 / JIS / IPA

**2. Architecture Design**

ISO 42010 / ISO 42020 / TOGAF / C4 / arc42 / 4+1

**3. Business Design**

DDD / BPMN / DMN / UML

**4. Application Design**

SOLID / GRASP / GoF / Clean Architecture

**5. API Design**

OpenAPI / AsyncAPI / GraphQL / gRPC

**6. Data Design**

ERD / SQL / Normalization / Data Modeling

**7. UI Design**

ISO 9241 / WCAG / Design Systems

**8. Infrastructure Design**

Cloud / CNCF / OCI / Kubernetes

**9. Implementation Design**

Language Style Guides / Secure Coding / Design Patterns / Code Quality

**10. Verification & Validation**

ISO 29119 / IEEE 1012 / OWASP ASVS / Quality Metrics

**横断的に適用するもの**

Quality

ISO 25000 / ISO 5055

Security

ISO 27001 / NIST / OWASP

Documentation

ISO 42010 / ADR / arc42

Traceability

ISO 29148 / 15289

AI

ISO 42001 / 5338 / NIST AI RMF

Governance

ISO 12207 / 42020

# **18. 特に重要な標準の優先順位**

すべての標準を同じレベルで採用する必要はありません。

私なら、汎用的な企業向けソフトウェア開発標準を作る場合、次のように分類します。

### **第1グループ：基盤として採用を検討すべきもの**

| 標準                 | 役割          |
| ------------------ | ----------- |
| ISO/IEC/IEEE 12207 | 開発ライフサイクル   |
| ISO/IEC/IEEE 29148 | 要求エンジニアリング  |
| ISO/IEC/IEEE 42010 | アーキテクチャ記述   |
| ISO/IEC/IEEE 42020 | アーキテクチャプロセス |
| ISO/IEC 25010      | 品質モデル       |
| ISO/IEC/IEEE 29119 | テスト         |
| UML                | 設計モデル       |
| ADR                | 設計判断        |
| SOLID / GRASP      | オブジェクト設計    |
| OWASP ASVS         | セキュリティ要求    |

### **第2グループ：設計対象に応じて採用するもの**

| 設計対象            | 推奨候補                           |
| --------------- | ------------------------------ |
| エンタープライズアーキテクチャ | TOGAF / ArchiMate              |
| ソフトウェア構造        | C4 / arc42 / 4+1               |
| 業務設計            | BPMN / DMN / DDD               |
| クラス設計           | UML / SOLID / GRASP            |
| API設計           | OpenAPI / AsyncAPI             |
| データベース設計        | ERD / SQL / 正規化                |
| UI設計            | ISO 9241 / WCAG                |
| セキュリティ設計        | NIST SSDF / OWASP              |
| クラウド設計          | Well-Architected / CNCF        |
| AI設計            | ISO 42001 / 5338 / NIST AI RMF |

### **第3グループ：技術・開発環境に応じて採用するもの**

- 言語別コーディング規約
- フレームワーク別設計ガイドライン
- データベース製品別設計規約
- クラウドサービス別設計規約
- UIコンポーネント設計規約
- CI/CD設計規約
- ログ・監視設計規約
- コンテナ設計規約
- メッセージング設計規約

# **19. 調査結果からの重要な考察**

ここは、標準体系を構築する際に特に重要です。

**1. 国際標準は、設計内容をすべて具体的に規定しているわけではない。**

例えば、ISO/IEC/IEEE 42010はアーキテクチャ記述の構造・表現に関する要求を定めますが、Clean Architectureを採用すべきか、Layered Architectureを採用すべきかまでは規定しません。

したがって、国際標準だけでは実装可能な設計規約を完成できません。

**2. 設計原則と設計規約は区別するべき。**

例えばSOLIDは設計原則です。一方、以下は組織で定める具体的な設計規約です。

- Controllerはどの責務を持つか
- Repositoryはどの層に配置するか
- Domain ModelからInfrastructureへの依存を禁止するか
- DTOとEntityを分離するか
- 例外をどの層で処理するか

原則を具体的なルールに変換する必要があります。

**3. 図の種類を定めるだけでは設計標準にならない。**

UMLのクラス図を使用すると決めても、クラスの責務、関連の方向、可視性、依存関係の制約などは別途規定が必要です。

**4. 標準には検証方法が必要。**

例えば、命名規約なら静的解析、APIならOpenAPI Validation、依存関係ならアーキテクチャテスト、セキュリティならASVSのチェックリストというように、可能な限り自動検証できる形にするべきです。

**5. 規格のバージョンと採用範囲を管理する必要がある。**

規格には改訂、廃止、後継版があります。また、国際規格とJISの発行・確認時期が異なることもあります。採用する規格番号、版、適用範囲、確認日を記録することが重要です。

# **20. 参考資料・公式情報源**

特に重要な一次情報源をまとめます。

| 組織                 | 公式サイト                                                                              | 主な情報               |
| ------------------ | ---------------------------------------------------------------------------------- | ------------------ |
| ISO                | [ISO Standards](https://www.iso.org/standards.html?utm_source=chatgpt.com)         | 国際規格               |
| IEC                | [IEC Webstore](https://webstore.iec.ch/?utm_source=chatgpt.com)                    | 電気・情報技術規格          |
| IEEE               | [IEEE Standards](https://standards.ieee.org/?utm_source=chatgpt.com)               | ソフトウェア工学規格         |
| OMG                | [OMG Specifications](https://www.omg.org/spec/?utm_source=chatgpt.com)             | UML・BPMN・SysML・DMN |
| IETF               | [RFC Editor](https://www.rfc-editor.org/?utm_source=chatgpt.com)                   | 通信・インターネット標準       |
| NIST               | [NIST CSRC](https://csrc.nist.gov/?utm_source=chatgpt.com)                         | セキュリティ標準           |
| OWASP              | [OWASP](https://owasp.org/?utm_source=chatgpt.com)                                 | アプリケーションセキュリティ     |
| IPA                | [IPA](https://www.ipa.go.jp/?utm_source=chatgpt.com)                               | 国内の開発標準・ガイドライン     |
| JSA                | [日本規格協会](https://www.jsa.or.jp/?utm_source=chatgpt.com)                            | JIS・ISO規格          |
| CNCF               | [CNCF](https://www.cncf.io/?utm_source=chatgpt.com)                                | クラウドネイティブ          |
| W3C                | [W3C Standards](https://www.w3.org/standards/?utm_source=chatgpt.com)              | Web標準              |
| OpenAPI Initiative | [OpenAPI Initiative](https://www.openapis.org/?utm_source=chatgpt.com)             | API仕様              |
| Google             | [Google Style Guides](https://google.github.io/styleguide/?utm_source=chatgpt.com) | 言語別規約              |
| Microsoft          | [Microsoft Learn](https://learn.microsoft.com/?utm_source=chatgpt.com)             | .NET・Azure設計       |

# **21. 次に進める場合の提案**

今回の調査結果を実際の開発標準として活用するなら、単なる標準一覧から、**Software Development Standards体系**に発展させるのがよいと思います。

特に、標準を次の4階層に分離することを推奨します。

Level 1

**International / Industry Standards**

ISO、IEC、IEEE、OMG、IETF、NISTなどの外部標準。

Level 2

**Engineering Principles & Practices**

SOLID、DDD、Clean Architecture、Design Patterns、Secure by Designなど。

Level 3

**Organization Development Standards**

組織独自の設計規約、命名規約、成果物規約、品質基準、レビュー基準。

Level 4

**Technology-specific Standards**

Java、C#、Python、React、WPF、PostgreSQL、AWSなどの技術別規約。

また、各標準を以下の情報で管理すると、AIによる設計・実装・レビューにも利用できます。

| 管理項目          | 内容              |
| ------------- | --------------- |
| Standard ID   | 標準の識別子          |
| Standard Name | 標準名称            |
| Category      | 分類              |
| Authority     | 策定主体            |
| Standard Type | 国際規格・業界標準・原則・規約 |
| Version       | バージョン           |
| Scope         | 適用範囲            |
| Requirements  | 規定内容            |
| Rules         | 具体的なルール         |
| Rationale     | 採用理由            |
| Validation    | 検証方法            |
| Exceptions    | 例外条件            |
| References    | 参照規格・関連標準       |
| Status        | 採用・参考・廃止など      |

**私のおすすめは、まず今回の一覧を基に標準カタログを作り、その後、個々の標準を具体的な設計ルールに落とし込むことです。**

そうすれば、単なる設計ガイドラインではなく、人間とAIの双方が参照でき、レビューや自動検証にも利用できる開発標準体系になります。