# **ISO/IEC/IEEE 29148 実践ガイドライン**

**Systems and software engineering — Life cycle processes — Requirements engineering**

国際規格

要求工学・要求管理

実践・実装ガイド

## **1. 調査の目的と基本方針**

ISO/IEC/IEEE 29148は、システムおよびソフトウェアのライフサイクル全体にわたって、要求を発見・定義・分析・仕様化・検証・妥当性確認・管理するための国際規格です。

この規格を単に「要求仕様書の書き方」として理解するのは不十分です。

本質的には、次の一連の活動を体系化する規格です。

## **Requirements Engineering の全体像**

**Stakeholder Needs**

ステークホルダーのニーズ・期待・課題

**Stakeholder Requirements**

ステークホルダー要求の定義

**System Requirements**

システム要求の分析・定義・割当て

**Software Requirements**

ソフトウェア要求の定義・仕様化

**Architecture / Design / Implementation**

設計・実装・検証への展開

各段階で分析・検証・妥当性確認・トレーサビリティ・変更管理を継続する

本ガイドラインでは、以下を目的とします。

1. ISO/IEC/IEEE 29148の体系と考え方を正確に理解する。
2. 要求工学の各プロセスを実務で適切に実行できるようにする。
3. 個々の要求と要求集合の品質を確保する。
4. 要求と設計・実装・テストを一貫して追跡できるようにする。
5. 要求情報を機械可読なデータとして管理できるようにする。
6. AIを活用した要求分析・仕様生成・レビュー・変更管理に対応する。
7. 大規模・長期運用のシステム開発にも適用できるようにする。

### **1.1 調査対象の規格と版**

**ISO/IEC/IEEE 29148:2018**

# **Edition 2**

2018年11月発行

ISOによる2024年の定期レビューで現行版として確認されています。

公式情報

[ISO — ISO/IEC/IEEE 29148:2018](https://www.iso.org/standard/72089.html?utm_source=chatgpt.com)

ただし、2026年12月時点では第3版のDIS（Draft International Standard）も公開され、国際規格化の手続きが進んでいます。したがって、実務上は次のように扱います。

- 現行規格への適合を評価する基準：29148:2018
- 次期規格への対応：DIS第3版の動向を確認
- 組織内ガイドライン：版を明記し、改訂差分を管理

[ISO — 次期 ISO/IEC/IEEE 29148（DIS第3版）](https://www.iso.org/standard/94091.html?utm_source=chatgpt.com)

なお、DISは確定した国際規格ではありません。以下では、2018年版を基本に整理し、次期版に関する情報を確定事項と混同しないようにします。

## **2. 規格の位置づけと関連規格**

### **2.1 ISO/IEC/IEEE 29148の役割**

29148は、要求工学に関する次の5つの領域を扱います。

| 領域                             | 内容                 |
| ------------------------------ | ------------------ |
| Requirements Concepts          | 要求の基本概念、要求の構造、品質   |
| Requirements Processes         | 要求を定義するためのプロセス     |
| Requirements Information Items | 要求関連の情報成果物         |
| Requirements Specification     | 要求仕様の構成と記載内容       |
| Requirements Management        | 要求の追跡、変更、ベースライン、測定 |

重要なのは、29148が要求文の品質だけでなく、要求を作り出すプロセスと、その結果として作成・管理する情報成果物まで規定していることです。

### **2.2 関連規格との関係**

29148だけで要求工学の全体を構築するのではなく、ライフサイクル、情報管理、アーキテクチャ、品質などの規格と組み合わせて使用します。

**ISO/IEC/IEEE 15288**

システムライフサイクルプロセス

**ISO/IEC/IEEE 12207**

ソフトウェアライフサイクルプロセス

要求関連プロセスを具体化

**ISO/IEC/IEEE 29148**

Requirements Engineering

要求情報と成果物の管理

**ISO/IEC/IEEE 15289**

ライフサイクル情報成果物の内容

**ISO/IEC/IEEE 42010**

アーキテクチャ記述

**ISO/IEC 25010**

製品品質モデル

**ISO/IEC/IEEE 15288 / 12207**

検証・妥当性確認

**ISO/IEC/IEEE 29119**

ソフトウェアテスト

| 規格                 | 役割              | 29148との関係         |
| ------------------ | --------------- | ----------------- |
| ISO/IEC/IEEE 15288 | システムライフサイクル     | システム要求工学の上位プロセス   |
| ISO/IEC/IEEE 12207 | ソフトウェアライフサイクル   | ソフトウェア要求工学の上位プロセス |
| ISO/IEC/IEEE 15289 | 情報成果物の内容        | 要求仕様書などの情報管理      |
| ISO/IEC/IEEE 42010 | アーキテクチャ記述       | 要求からアーキテクチャへの展開   |
| ISO/IEC 25010      | 製品品質モデル         | 非機能要求・品質要求の体系化    |
| ISO/IEC/IEEE 29119 | ソフトウェアテスト       | 要求の検証とテスト設計       |
| ISO/IEC/IEEE 24748 | ライフサイクル管理のガイダンス | プロセスの適用・ライフサイクル設計 |

特に重要なのは、15288・12207・15289です。

- 15288・12207：どのようなライフサイクルプロセスを実行するか。
- 29148：要求工学をどのように実施し、何を定義するか。
- 15289：ライフサイクルで扱う情報成果物をどのように構成するか。

また、42010は要求とアーキテクチャを混同しないために重要です。要求は何を実現すべきかを表し、アーキテクチャはそれを実現するシステム構造・構成・関係を記述します。

公式の規格情報：

- [ISO/IEC/IEEE 15288](https://standards.ieee.org/ieee/15288/10424/?utm_source=chatgpt.com)
- [ISO/IEC/IEEE 29148](https://standards.ieee.org/ieee/29148/6937/?utm_source=chatgpt.com)
- [IEC — ISO/IEC/IEEE 29148](https://webstore.iec.ch/en/publication/64315?utm_source=chatgpt.com)

## **3. ISO/IEC/IEEE 29148:2018の規格構成**

2018年版の規格は、要求工学を概念・プロセス・情報成果物の3つの観点から体系化しています。

| 章       | 内容                                       | 実務上の意味       |
| ------- | ---------------------------------------- | ------------ |
| 1       | Scope                                    | 適用範囲         |
| 2       | Normative references                     | 引用規格         |
| 3       | Terms, definitions and abbreviated terms | 用語・定義        |
| 4       | Conformance                              | 適合性          |
| 5       | Concepts                                 | 要求工学の基本概念    |
| 6       | Processes                                | 要求工学プロセス     |
| 7       | Information items                        | 情報成果物の基本事項   |
| 8       | Information item documentation           | 情報成果物の文書化    |
| 9       | Information item content                 | 情報成果物の具体的な内容 |
| Annex A | System Operational Concept               | システム運用概念     |
| Annex B | Concept of Operations                    | 運用構想         |
| Annex C | Tailoring policies                       | テーラリング方針     |

特に重要なのは第5・6・9章です。

- 第5章：良い要求とは何か。
- 第6章：良い要求をどのように作るか。
- 第9章：その結果をどのような情報成果物として表現するか。

この3つを分離して理解することが、29148を正しく使いこなすための出発点です。

# **4. Requirements Engineeringの基本概念**

## **4.1 NeedとRequirementの違い**

最も重要な概念の一つです。

\*\*Need（ニーズ）\*\*は、ステークホルダーが必要としている能力、状態、価値、解決したい問題などです。

\*\*Requirement（要求）\*\*は、そのニーズを対象システムなどが満たすべき条件として、具体的・明確に表現したものです。

例：

| 区分                      | 内容                               |
| ----------------------- | -------------------------------- |
| Need                    | 業務担当者が大量の注文を効率的に処理したい            |
| Stakeholder Requirement | 注文担当者は注文情報を一元的に確認できること           |
| System Requirement      | システムは登録された注文情報を検索・表示できること        |
| Software Requirement    | 注文検索機能は指定された検索条件に一致する注文情報を返却すること |

この変換では、単に文章を言い換えるのではなく、要求の主体・対象・条件・制約・検証方法を明確にします。

### **実践ルール**

1. NeedとRequirementを同じ情報要素として扱わない。
2. Needをそのまま実装要求にしない。
3. NeedからRequirementへの変換根拠を記録する。
4. Requirementの対象となるシステムやシステム要素を明示する。
5. 要求が元のNeedを満たしているか確認する。

## **4.2 Stakeholder**

Stakeholderは、システムのライフサイクルや、システムが満たすべき特性に関心・利害を持つ個人または組織です。

ステークホルダーは利用者だけではありません。

| Stakeholder            | 関心事項     |
| ---------------------- | -------- |
| Customer               | 契約・提供価値  |
| End User               | 操作性・業務遂行 |
| Operator               | 運用・監視    |
| Administrator          | 管理・設定    |
| Developer              | 開発・保守    |
| Maintainer             | 保守性・障害対応 |
| Security Administrator | セキュリティ   |
| Auditor                | 監査証跡・統制  |
| Regulator              | 法規制・適合性  |
| Supplier               | 提供・連携・契約 |

### **実践ルール**

Stakeholderは単なる利用者一覧ではなく、要求の発生源・承認者・検証参加者を特定するための情報です。

最低限、以下を管理します。

- Stakeholder ID
- 名前・組織
- Stakeholder Type
- 関心事項
- 責任・権限
- 関連するNeeds
- 関連するRequirements
- 承認・確認の役割

## **4.3 Requirementの構造**

要求は単なる文章ではありません。

要求の文章に加え、条件・制約・属性・根拠・検証方法などによって構成される情報です。

**Requirement Information Model**

**Requirement**

要求本文・識別子・要求対象

**Conditions**

成立条件・適用条件

**Constraints**

制約条件

**Attributes**

優先度・状態・リスク

**Rationale**

要求の根拠・理由

**Verification**

検証方法・合格基準

**Traceability**

上位・下位・関連要素

注意点として、条件・制約・仮定は、それ自体が必ずしもRequirementではありません。

例えば、次のように区別します。

- Requirement：システムが満たすべき条件。
- Constraint：解決策に課される制約。
- Assumption：分析・設計の前提。
- Condition：要求が適用される状況。
- Rationale：要求を設定した理由。

これらを一つの文章に混在させると、要求の変更・検証・追跡が困難になります。

## **4.4 Requirementの階層**

要求はシステムの構造や抽象度に応じて複数の階層で定義されます。

代表的な階層は次のとおりです。

**Business / Mission**

事業・ミッション上の目的

**Stakeholder**

ステークホルダーの要求

**System**

システム全体の要求

**System Element**

システム構成要素の要求

**Software**

ソフトウェアの要求

**Software Element**

ソフトウェア構成要素の要求

この階層は、すべてのプロジェクトで固定的に適用するものではありません。

システム構造や開発対象に応じて適切な粒度を選択します。

また、要求の階層構造と、要求間のトレーサビリティ関係は区別してください。

- 階層構造：要求をどのレベルで整理するか。
- トレーサビリティ：要求がどの情報から導出され、何に展開され、何によって検証されるか。

一つの要求が複数の上位要求から導出される場合もあり、要求の関係は単純な親子ツリーにはなりません。

# **5. 要求品質の確保**

29148を実践するうえで最も重要な領域です。

要求の品質は、個々のRequirementの品質と、Requirements Set全体の品質に分けて評価します。

## **5.1 個々のRequirementの品質特性**

ISO/IEC/IEEE 29148:2018の5.2.5では、要求に以下の7つの特性を求めています。

| 特性          | 意味    | 確認事項                 |
| ----------- | ----- | -------------------- |
| Necessary   | 必要性   | 不要な要求ではないか           |
| Appropriate | 適切性   | 要求の詳細度が適切か           |
| Singular    | 単一性   | 一つの要求に複数の要求が混在していないか |
| Feasible    | 実現可能性 | 技術・費用・期間上実現できるか      |
| Verifiable  | 検証可能性 | 実現したことを客観的に確認できるか    |
| Correct     | 正確性   | 元のNeedを正しく表現しているか    |
| Conforming  | 規約適合性 | 定められた記述規約に従っているか     |

### **重要なポイント**

**Necessary**

要求がなくても他の要求の実装によって同じ能力が実現できる場合、重複・不要な要求である可能性があります。

**Appropriate**

上位要求に必要以上の設計詳細を含めないことが重要です。

例えば、システム要求に特定のプログラミング言語やデータベース製品を指定するのは、正当な制約がない限り適切ではありません。

**Singular**

一つの要求には原則として一つの能力・特性・制約を定義します。

**Feasible**

個別要求の実現可能性を評価するだけでなく、要求集合全体として実現可能かを確認します。

**Verifiable**

検証方法・測定条件・合格基準が明確であることが重要です。

**Correct**

要求が元のNeedやステークホルダーの意図を正確に表している必要があります。

**Conforming**

組織やプロジェクトで定めた要求記述規約に従っている必要があります。

## **5.2 Requirements Setの品質特性**

5.2.6では、要求集合に対して次の5つの特性を定義しています。

| 特性                   | 意味       | 確認事項               |
| -------------------- | -------- | ------------------ |
| Complete             | 完全性      | 必要な要求が漏れなく含まれているか  |
| Consistent           | 一貫性      | 要求間に矛盾・重複がないか      |
| Feasible             | 実現可能性    | 要求集合全体を実現できるか      |
| Comprehensible       | 理解可能性    | 要求集合の内容と関係を理解できるか  |
| Able to be validated | 妥当性確認可能性 | 要求を満たせばNeedが満たされるか |

個々の要求が優れていても、要求集合全体の品質が低ければ、システムは正しく構築できません。

例えば、

- 個々の性能要求は実現可能。
- 個々のセキュリティ要求も実現可能。
- 個々の可用性要求も実現可能。

しかし、すべてを同時に満たそうとすると、予算・性能・構成上の制約により実現できないことがあります。

このような問題は、要求集合全体の分析によって発見する必要があります。

## **5.3 要求記述の基本ルール**

要求を自然言語で記述する場合は、次の原則を適用します。

1. 主語を明確にする。
2. 要求対象を明確にする。
3. 実現すべき動作・能力・特性を明確にする。
4. 必要な条件を明確にする。
5. 定量的な基準を設定する。
6. 要求の検証方法を定義できるようにする。
7. 何を実現するかを記述し、原則として実装方法を指定しない。
8. 曖昧な表現を避ける。
9. 一つの要求に複数の要求を詰め込まない。
10. 用語・単位・表記を統一する。

### **5.3.1 要求文の基本形式**

実務では次の形式を推奨します。

```plaintext
[要求対象] は、
[適用条件] において、
[実現すべき動作・能力] を
[測定可能な条件・制約] で満たすこと。
```

例：

**悪い例**

```plaintext
システムは、検索を高速に実行すること。
```

問題点：

- 高速の定義がない。
- 検索対象が不明。
- 検索条件が不明。
- 測定条件が不明。
- 合格基準が不明。

**改善例**

```plaintext
システムは、通常運用時において、
検索対象が10万件以下の場合、
指定された検索条件に一致するデータを、
95パーセンタイル応答時間2秒以内に返却すること。
```

これにより、対象・条件・測定基準を明確にできます。

ただし、10万件や2秒という数値は例示であり、実際の要求は業務ニーズや技術的な実現可能性を分析して決定します。

### **5.3.2 曖昧な表現**

以下の表現は、そのまま要求に使用しないようにします。

| 曖昧な表現  | 改善方法               |
| ------ | ------------------ |
| 高速に    | 応答時間・処理時間を定義       |
| 使いやすく  | 操作時間・操作回数・成功率などを定義 |
| 適切に    | 判断条件・判定基準を定義       |
| 必要に応じて | 適用条件を明示            |
| できるだけ  | 優先度・目標値を明示         |
| 十分な    | 必要量・閾値を定義          |
| 安全に    | 脅威・リスク・対策・評価基準を定義  |
| 柔軟に    | 変更可能な対象・範囲を定義      |
| 最新の    | 対象バージョン・更新頻度を定義    |

特に注意すべき表現：

- ほとんど
- 可能な限り
- 原則として
- 適宜
- 通常
- 迅速に
- 直感的に
- ユーザーフレンドリー
- 必要な場合
- 十分な性能

これらを使用する必要がある場合は、定義・条件・例外を明記します。

### **5.3.3 Shall / Should / Will / May**

29148では、要求の拘束力を区別するための言葉の使い分けが重要です。

| 用語     | 用途       | 拘束力 |
| ------ | -------- | --- |
| shall  | 必須要求     | 必須  |
| should | 推奨・希望    | 非必須 |
| will   | 事実・予定・宣言 | 非必須 |
| may    | 許可・可能性   | 非必須 |

特に、Requirementとして管理する必須条件には`shall`を使用する方式が基本です。

日本語で記述する場合は、組織内規約で次のように対応付けることを推奨します。

| 英語     | 日本語の記述例       |
| ------ | ------------- |
| shall  | ～すること         |
| should | ～することが望ましい    |
| will   | ～する予定である／～となる |
| may    | ～してもよい        |

`must`はshallとの意味の混同を招くため、規約上避けることを推奨します。

また、ユーザーストーリーなどのアジャイル形式を採用する場合でも、必須条件・受入条件・優先度・検証方法を明確にし、要求としての品質を確保します。

## **5.4 要求の検証と妥当性確認**

ここは特に混同されやすい領域です。

| 項目   | Verification                | Validation                         |
| ---- | --------------------------- | ---------------------------------- |
| 日本語  | 検証                          | 妥当性確認                              |
| 対象   | 要求の品質・適切な記述                 | ステークホルダーのNeed                      |
| 目的   | 要求が正しく記述されているか              | 正しい要求を定義しているか                      |
| 主な問い | Are we specifying it right? | Are we specifying the right thing? |
| 参加者  | 要求分析者・技術者・QA                | ステークホルダー・顧客・利用者                    |

### **Verificationの例**

- 要求が一意に識別されているか。
- 一つの要求に一つの能力が記載されているか。
- 数値・単位・条件が明確か。
- 実現可能か。
- 検証方法を定義できるか。
- 他の要求と矛盾していないか。

### **Validationの例**

- 本当に業務上の問題を解決できるか。
- ステークホルダーの期待を満たすか。
- 想定する運用環境で利用できるか。
- 要求集合全体で目的を達成できるか。

**重要：要求のVerificationに合格しても、Validationに合格したとは限りません。**

# **6. 要求工学プロセスの実践**

ISO/IEC/IEEE 29148:2018の第6章を中心に、実務上のプロセスを整理します。

## **6.1 要求工学の主要プロセス**

主要な要求定義プロセスは次の3つです。

1. Business or Mission Analysis
2. Stakeholder Needs and Requirements Definition
3. System [System/Software] Requirements Definition

これに、Requirements Managementと、アーキテクチャ・検証・妥当性確認との連携が加わります。

## **要求工学プロセスモデル**

**1. Business / Mission Analysis**

問題・機会・目的・解決空間を明確化

**2. Stakeholder Needs and Requirements**

ステークホルダー・ニーズ・要求の定義

**3. System / Software Requirements Definition**

システム・ソフトウェア要求の定義

**4. Architecture and Design**

要求の割当て・分解・導出・構造化

**5. Implementation / Verification**

実装と要求充足の確認

**Requirements Management**

全工程を横断する追跡・変更・ベースライン・測定

**Verification / Validation**

各段階で継続的に実施する

このプロセスは一方向のウォーターフォールではありません。29148では反復（Iteration）と再帰（Recursion）が重要な考え方として扱われています。

## **6.2 Business or Mission Analysis**

### **目的**

事業・ミッション上の問題や機会を明確にし、解決策の候補を分析するプロセスです。

ここでは、いきなりシステム機能を定義してはいけません。

まず、なぜシステムを構築するのかを明確にします。

### **主な活動**

| 活動                     | 実施内容    | 成果物例                  |
| ---------------------- | ------- | --------------------- |
| Prepare                | 分析の準備   | 分析計画                  |
| Define Problem         | 問題の定義   | Problem Statement     |
| Identify Opportunities | 機会の特定   | Opportunity Statement |
| Define Objectives      | 目的の定義   | Business Objectives   |
| Analyze Solution Space | 解決空間の分析 | Solution Alternatives |
| Evaluate Alternatives  | 候補評価    | Evaluation Results    |
| Select Solution Class  | 解決策の選択  | Preferred Solution    |

### **分析すべき事項**

- 現状の業務・システム環境
- 問題・課題・機会
- 事業目標
- 成功条件
- ステークホルダー
- 外部環境
- 運用環境
- 法律・規制
- 技術的・経済的制約
- システム導入の必要性

### **実践上の注意**

Business RequirementとSystem Requirementを混同しないことが重要です。

例えば、

「注文処理時間を短縮したい」

というのは事業上の目的・Needであり、具体的なシステム要求ではありません。

まず現状と目標を明らかにし、その後、システムによって実現すべき能力に変換します。

## **6.3 Stakeholder Needs and Requirements Definition**

### **目的**

ステークホルダーのニーズを特定し、システムが運用環境の中で実現すべき要求に変換します。

### **主な活動**

| 活動                                | 内容            |
| --------------------------------- | ------------- |
| Prepare                           | 要求定義の準備       |
| Identify Stakeholders             | ステークホルダーの特定   |
| Identify Needs                    | Needの抽出       |
| Define Operational Concepts       | 運用概念の定義       |
| Develop Stakeholder Requirements  | ステークホルダー要求の作成 |
| Analyze Stakeholder Requirements  | 要求分析          |
| Validate Stakeholder Requirements | 要求の妥当性確認      |
| Manage Stakeholder Requirements   | 要求の管理         |

### **Needの抽出方法**

実務では複数の手法を組み合わせます。

| 手法                       | 用途           |
| ------------------------ | ------------ |
| Interview                | 個別ヒアリング      |
| Workshop                 | 関係者による共同分析   |
| Questionnaire            | 大量の利用者から情報収集 |
| Observation              | 実際の業務観察      |
| Document Analysis        | 既存文書・規程・仕様分析 |
| Prototyping              | プロトタイプによる確認  |
| Scenario Analysis        | 利用シナリオの分析    |
| Existing System Analysis | 既存システムの分析    |

### **実践上の注意**

要求を収集するときは、次の情報を区別して記録します。

- Stakeholder Statement：ステークホルダーが発言した内容
- Need：解決したい問題や必要な能力
- Requirement：対象システムが満たすべき条件
- Constraint：要求に影響する制約
- Assumption：分析上の前提
- Evidence：根拠となる情報

これにより、要求の誤解や誤った変換を防止できます。

## **6.4 System [System/Software] Requirements Definition**

### **目的**

ステークホルダー要求を分析し、システムが満たすべき要求を定義します。

ソフトウェア開発の場合は、システム全体の要求と、ソフトウェアが担当する要求を明確に区別します。

### **主な活動**

| 活動                          | 内容          |
| --------------------------- | ----------- |
| Prepare                     | システム要求定義の準備 |
| Define System Functions     | システム機能の定義   |
| Define Interfaces           | インターフェースの定義 |
| Define Quality Requirements | 品質・性能などの定義  |
| Define Constraints          | 制約条件の定義     |
| Define System Requirements  | 要求の作成       |
| Analyze Requirements        | 要求の分析       |
| Validate Requirements       | 要求の妥当性確認    |
| Manage Requirements         | 要求の管理       |

### **定義する要求の種類**

- Functional Requirements
- Performance Requirements
- Interface Requirements
- Quality Requirements
- Security Requirements
- Safety Requirements
- Operational Requirements
- Environmental Requirements
- Design Constraints
- Life Cycle Requirements
- Regulatory Requirements

ここで重要なのは、機能要求だけでなく、性能・セキュリティ・運用・保守・移行・廃棄までを含めてシステムを定義することです。

## **6.5 Architecture and Designとの連携**

要求工学は要求定義で終了しません。

アーキテクチャと設計の過程で、要求の割当て、分解、導出を繰り返します。

例えば、システム全体に対して定義された性能要求を、各システム要素やソフトウェアコンポーネントに割り当てます。

このとき、単に要求をコピーするのではなく、各要素が担うべき能力を明確にします。

重要な区別：

| 概念            | 内容                      |
| ------------- | ----------------------- |
| Allocation    | 要求をシステム要素に割り当てる         |
| Decomposition | 上位要求を下位要求に分解する          |
| Derivation    | 上位要求や設計判断などから新しい要求を導出する |
| Refinement    | 要求をより詳細・具体的にする          |
| Verification  | 要求の品質や充足を確認する           |
| Validation    | 元のNeedや目的を満たすか確認する      |

**注意：Derived Requirementは、必ずしも単純な親子関係を持つとは限りません。**

例えば、セキュリティ要求は、複数のステークホルダー要求、法令、脅威分析、アーキテクチャ判断から導出される可能性があります。

## **6.6 IterationとRecursion**

この2つは29148を正しく使うために重要です。

| 概念        | 意味                 | 例                   |
| --------- | ------------------ | ------------------- |
| Iteration | 同じレベルの活動を繰り返す      | 要求分析を再実施する          |
| Recursion | 下位レベルへ同様のプロセスを適用する | システム要求から構成要素要求を定義する |

### **Iterationの例**

1. 要求を作成する。
2. 要求を分析する。
3. ステークホルダーに確認する。
4. 不足や矛盾を発見する。
5. 要求を修正する。
6. 再度レビューする。

### **Recursionの例**

1. システム要求を定義する。
2. システムアーキテクチャを定義する。
3. システム要素に要求を割り当てる。
4. 各要素の要求を定義する。
5. 必要に応じてさらに下位の要素に展開する。

この考え方によって、大規模システムでも要求を一貫して管理できます。

# **7. Requirements Specificationと情報成果物**

## **7.1 主要な仕様書**

29148では、代表的な要求仕様の情報成果物として次の4つを扱います。

| 略称   | 名称                                     | 役割         |
| ---- | -------------------------------------- | ---------- |
| BRS  | Business Requirements Specification    | 事業・ミッション要求 |
| StRS | Stakeholder Requirements Specification | ステークホルダー要求 |
| SyRS | System Requirements Specification      | システム要求     |
| SRS  | Software Requirements Specification    | ソフトウェア要求   |

これらは単純に4冊の文書を作ればよいという意味ではありません。

システムの規模や構造に応じて、複数の仕様書を作成したり、一つの情報基盤から複数の仕様書を生成したりできます。

### **7.1.1 BRS**

事業・ミッションの問題、機会、目的、要求、解決策に必要な条件を記録します。

主な内容：

- Purpose
- Scope
- Business Context
- Business Problem
- Business Opportunity
- Business Objectives
- Business Requirements
- Business Constraints
- Business Rules
- Stakeholders
- Success Criteria

### **7.1.2 StRS**

ステークホルダーがシステムに求める特性・能力・条件を記録します。

主な内容：

- Purpose
- Scope
- System Context
- Stakeholder Identification
- Stakeholder Needs
- Stakeholder Requirements
- Operational Concepts
- Operational Scenarios
- Constraints
- Assumptions
- Validation Criteria

### **7.1.3 SyRS**

システム全体およびシステム要素に対する要求を記録します。

主な内容：

- System Purpose
- System Scope
- System Overview
- Functional Requirements
- Usability Requirements
- Performance Requirements
- Interface Requirements
- Operational Requirements
- Modes and States
- Security Requirements
- Information Management Requirements
- Policy and Regulation Requirements
- Life Cycle Sustainment Requirements
- Verification
- Assumptions and Dependencies

### **7.1.4 SRS**

ソフトウェアに対する要求を記録します。

主な内容：

- Purpose
- Scope
- Product Perspective
- Product Functions
- User Characteristics
- Limitations
- Assumptions and Dependencies
- Apportioning of Requirements
- Specified Requirements
- External Interfaces
- Functional Requirements
- Usability Requirements
- Performance Requirements
- Logical Database Requirements
- Design Constraints
- Standards Compliance
- Software System Attributes
- Verification
- Supporting Information

## **7.2 仕様書とRequirementの関係**

ここは情報モデルを設計する際に非常に重要です。

**BRS・StRS・SyRS・SRSは、Requirementそのものではなく、要求情報を整理・提示するSpecificationです。**

例えば、次のように考えます。

```plaintext
Requirement
  REQ-001
  REQ-002
  REQ-003
  REQ-004

Specification
  BRS
    REQ-001
    REQ-002

  StRS
    REQ-001
    REQ-002
    REQ-003

  SyRS
    REQ-003
    REQ-004

  SRS
    REQ-004
```

同じ要求情報を複数のSpecificationのビューとして表示することもできます。

ただし、要求の意味や承認状態をSpecificationごとに別管理してはいけません。

## **7.3 System Operational ConceptとConcept of Operations**

この2つも重要な情報成果物です。

| 項目   | System Operational Concept | Concept of Operations |
| ---- | -------------------------- | --------------------- |
| 主な目的 | システムの運用概念を定義               | 運用の全体像を伝える            |
| 主な観点 | システムの運用・構成・能力              | 利用者・組織・運用シナリオ         |
| 用途   | システム要求の定義                  | ステークホルダーとの共通理解        |
| 位置づけ | Annex Aで規定                 | Annex Bでガイダンス         |

ConOpsは、システムの技術的な仕様だけでは表現できない、業務・組織・運用・利用者の視点を明確にするために有効です。

## **7.4 情報成果物の管理原則**

仕様書は、情報を管理する唯一のデータベースである必要はありません。

実務では、次のような管理方式を推奨します。

- Requirement：個別の要求情報
- Specification：要求情報の論理的な集合
- Document：人間が読むための出力物
- Baseline：承認された時点の情報構成
- Relationship：情報要素間の関係
- Evidence：根拠・検証結果・証跡

この方式では、仕様書をMarkdownやPDFで生成し、要求データを別途構造化して管理できます。

# **8. Requirements Traceability**

## **8.1 トレーサビリティの基本概念**

Requirements Traceabilityは、要求の導出経路と、要求が下位の要素に割り当てられる経路を識別・記録することです。

29148では、上位方向（Derivation）と下位方向（Allocation / Flow-down）の両方を重要視します。

実務では、要求と以下の情報を関連付けます。

- Business Objectives
- Stakeholder Needs
- Stakeholder Requirements
- System Requirements
- Software Requirements
- Architecture
- Design
- Implementation
- Test Cases
- Verification Results
- Validation Results
- Defects
- Change Requests
- Evidence

## **8.2 トレーサビリティの全体モデル**

## **End-to-End Traceability**

**Business Objectives**

事業目的

**Stakeholder Needs**

ステークホルダーのニーズ

**Stakeholder Requirements**

ステークホルダー要求

**System Requirements**

システム要求

**Software Requirements**

ソフトウェア要求

**Architecture / Design**

アーキテクチャ・設計

**Implementation**

実装

**Test / Verification**

テスト・検証

**Validation / Evidence**

妥当性確認・証跡

導出・割当て・実現・検証・妥当性確認の関係を追跡する

重要なのは、すべての情報要素を一つの親子階層に押し込まないことです。

例えば、

- Requirement AはNeed AとNeed Bから導出される。
- Requirement AはArchitecture AとArchitecture Bに割り当てられる。
- Requirement Aは複数のTest Caseによって検証される。
- Test Caseは複数のRequirementを検証する。

このような多対多の関係を表現できる必要があります。

## **8.3 トレーサビリティの種類**

| 分類                         | 方向・関係      | 目的            |
| -------------------------- | ---------- | ------------- |
| Forward Traceability       | 上位から下位     | 要求の実現状況を確認    |
| Backward Traceability      | 下位から上位     | 要求の根拠を確認      |
| Bidirectional Traceability | 双方向        | 漏れ・過剰実装を検出    |
| Horizontal Traceability    | 同一レベル      | 要求間の整合性を確認    |
| Vertical Traceability      | 階層間        | 上位・下位要求の関係を確認 |
| Verification Traceability  | 要求と検証      | 要求の検証状況を確認    |
| Validation Traceability    | Needと妥当性確認 | 目的達成を確認       |
| Change Traceability        | 変更と関連要素    | 変更影響を分析       |

### **8.3.1 Forward Traceability**

上位要求から下位の設計・実装・テストまで追跡します。

確認できること：

- 要求が設計されているか。
- 要求が実装されているか。
- 要求がテストされているか。
- 未実装の要求がないか。

### **8.3.2 Backward Traceability**

実装やテストから上位の要求・Needに遡ります。

確認できること：

- 実装に根拠があるか。
- 要求に結びつかない機能がないか。
- 変更の理由が明確か。
- 不要な実装がないか。

## **8.4 RelationshipとTraceabilityを分離する**

データモデルを設計する際は、RelationshipとTraceability Analysisを分けることを推奨します。

| 概念                    | 役割             |
| --------------------- | -------------- |
| Relationship          | 情報要素間の関係そのもの   |
| Traceability          | 関係をたどる能力・活動    |
| Traceability Analysis | 追跡結果を分析する活動    |
| Traceability Matrix   | 関係を一覧表示する情報ビュー |

Relationshipには、少なくとも次の情報を持たせます。

```yaml
relationship_id: REL-0001
source_id: REQ-001
target_id: NEED-001
relationship_type: DERIVED_FROM
direction: OUTGOING
rationale: "注文処理の効率化というニーズを実現するため"
evidence:
  - EVD-001
status: ACTIVE
```

この例では、REQ-001がNEED-001から導出されたことを表します。

実際の方向の定義は、システム全体で統一します。

推奨するRelationship Type：

| Relationship Type | 意味    |
| ----------------- | ----- |
| DERIVED_FROM      | 導出元   |
| REFINES           | 詳細化   |
| DECOMPOSES_INTO   | 分解    |
| ALLOCATED_TO      | 割当て   |
| SATISFIED_BY      | 実現    |
| VERIFIED_BY       | 検証    |
| VALIDATED_BY      | 妥当性確認 |
| DEPENDS_ON        | 依存    |
| CONSTRAINED_BY    | 制約    |
| CONFLICTS_WITH    | 矛盾    |
| DUPLICATES        | 重複    |
| RELATED_TO        | 関連    |

このほか、Architecture・Design・Implementation・Testなど、情報要素の種類に応じて関係を定義します。

## **8.5 Requirements Traceability Matrix（RTM）**

RTMは、要求と関連する情報を表形式で整理するための情報成果物です。

例：

| Requirement | Need     | Design  | Implementation | Test     | Status   |
| ----------- | -------- | ------- | -------------- | -------- | -------- |
| REQ-001     | NEED-001 | DES-001 | IMP-001        | TEST-001 | Verified |
| REQ-002     | NEED-002 | DES-002 | IMP-002        | TEST-002 | Verified |
| REQ-003     | NEED-003 | DES-003 | IMP-003        | TEST-003 | Pending  |

実際のRTMは、目的に応じて複数のビューを用意すると効果的です。

- Need → Requirement
- Requirement → Requirement
- Requirement → Architecture
- Requirement → Design
- Requirement → Implementation
- Requirement → Test
- Requirement → Evidence

**RTMはトレーサビリティそのものではありません。**

RTMは、トレーサビリティ関係を特定の目的で表示したビューです。

# **9. Requirements Management**

## **9.1 要求管理の基本**

要求管理は、要求が作成された時点で終了する活動ではありません。

要求の作成から、承認、変更、廃止、保守まで、ライフサイクル全体にわたって実施します。

管理対象には、要求本文だけでなく、関連するコンテキスト・根拠・履歴・仕様・ベースラインなども含まれます。

## **9.2 Requirementの属性**

29148の5.2.8では、要求の分析・識別・管理を支援するために、要求属性を関連付けることを扱っています。

実務では次の属性を推奨します。

| 属性                    | 説明       | 必須推奨 |
| --------------------- | -------- | ---- |
| Requirement ID        | 一意識別子    | 必須   |
| Name                  | 要求名      | 推奨   |
| Statement             | 要求本文     | 必須   |
| Requirement Type      | 要求分類     | 必須   |
| Requirement Level     | 要求階層     | 必須   |
| Source                | 要求の発生源   | 必須   |
| Rationale             | 要求の根拠    | 必須   |
| Priority              | 優先度      | 必須   |
| Status                | 状態       | 必須   |
| Owner                 | 責任者      | 必須   |
| Risk                  | リスク      | 推奨   |
| Verification Method   | 検証方法     | 必須   |
| Verification Criteria | 合格基準     | 必須   |
| Acceptance Criteria   | 受入条件     | 条件付き |
| Dependencies          | 依存関係     | 推奨   |
| Applicability         | 適用条件     | 条件付き |
| Baseline              | 所属ベースライン | 必須   |
| Version               | バージョン    | 必須   |
| Created At            | 作成日時     | 必須   |
| Updated At            | 更新日時     | 必須   |

注意：この表は29148に記載されているすべての属性の一覧ではありません。規格の属性概念を実務用に拡張した推奨モデルです。

## **9.3 要求識別子**

要求IDは、要求のライフサイクルを通じて変わらない識別子にします。

例えば、

```plaintext
REQ-000001
REQ-000002
REQ-000003
```

要求IDのルール：

1. 一意であること。
2. 一度割り当てたIDを変更しないこと。
3. 削除したIDを再利用しないこと。
4. 要求本文が変更されても同じ要求として扱える場合はIDを維持すること。
5. 意味が大きく変わる場合は、新規要求として扱うことを検討する。

IDに階層や分類を過剰に埋め込むことは推奨しません。

例えば、`REQ-SEC-DB-001`のようなIDは、分類や所属が変更されたときに識別子の意味と実際の属性が不一致になる可能性があります。

IDは不変にし、分類・階層・所属は独立した属性として管理する方が安全です。

## **9.4 Requirement Status**

要求の状態は、組織内で統一したライフサイクルを定義します。

推奨例：

## **Requirement Lifecycle**

**DRAFT**

作成中

**IN_REVIEW**

レビュー中

**APPROVED**

承認済み

**BASELINED**

ベースライン確定

**IMPLEMENTED**

実装済み

**VERIFIED**

検証済み

**VALIDATED**

妥当性確認済み

**RETIRED**

廃止

これは推奨ライフサイクル例であり、規格が要求する固定の状態一覧ではありません。

実務では、状態と承認を分離することも重要です。

例えば、

- Requirement Status：DRAFT
- Approval Status：APPROVED

というような組み合わせを不用意に許さず、状態遷移ルールを定義します。

また、承認状態と実装状態、検証状態、妥当性確認状態は、それぞれ別の概念として管理すると、複雑なライフサイクルに対応しやすくなります。

## **9.5 Requirements Change Management**

要求変更は避けられません。

問題なのは変更そのものではなく、影響分析・承認・履歴管理を行わない変更です。

### **変更管理プロセス**

**1. Change Request**

変更要求の登録

**2. Impact Analysis**

関連要求・設計・実装・テストへの影響分析

**3. Review**

関係者によるレビュー

**4. Approval**

権限者による承認

**5. Update**

要求・関連情報の更新

**6. Baseline**

新しいベースラインの確定

**7. Verification**

変更後の確認・再検証

### **変更影響分析**

変更を承認する前に、最低限次の項目を分析します。

| 分析対象            | 確認内容         |
| --------------- | ------------ |
| Business        | 事業目的への影響     |
| Stakeholder     | 利用者・関係者への影響  |
| Requirements    | 関連要求への影響     |
| Architecture    | アーキテクチャへの影響  |
| Design          | 設計への影響       |
| Implementation  | 実装への影響       |
| Database        | データ構造への影響    |
| Interface       | API・外部連携への影響 |
| Test            | テストへの影響      |
| Security        | セキュリティへの影響   |
| Operation       | 運用への影響       |
| Cost / Schedule | 費用・期間への影響    |

変更後は、トレーサビリティを再評価し、影響を受ける情報要素のレビュー・再検証を実施します。

## **9.6 Baseline Management**

Baselineは、特定時点において正式に承認・固定された構成です。

要求管理では、次のベースラインを区別することを推奨します。

- Business Requirements Baseline
- Stakeholder Requirements Baseline
- System Requirements Baseline
- Software Requirements Baseline
- Design Baseline
- Test Baseline

ベースラインには次の情報を持たせます。

```yaml
baseline_id: BASE-001
name: Software Requirements Baseline
scope:
  - SPEC-SRS-001
version: 1.0.0
status: APPROVED
approved_by: ROLE-REQUIREMENTS-BOARD
approved_at: "2026-12-28T00:00:00+09:00"
revision: 1
```

重要なのは、現在の要求だけでなく、過去の承認時点の要求を再現できることです。

要求の変更履歴とベースライン履歴は分けて管理します。

# **10. Requirements Measurement**

29148の6.6.3では、要求に関する測定を扱っています。

要求管理を成熟させるには、作業量ではなく、要求の品質と管理状況を客観的に測定することが重要です。

## **10.1 推奨メトリクス**

| 分類           | メトリクス       | 目的        |
| ------------ | ----------- | --------- |
| Completeness | 未定義項目率      | 要求の不足を検出  |
| Quality      | 品質チェック合格率   | 要求品質を測定   |
| Traceability | トレーサビリティ充足率 | 関連付け漏れを検出 |
| Verification | 検証完了率       | 要求の検証状況   |
| Validation   | 妥当性確認完了率    | Needとの整合性 |
| Change       | 変更要求数       | 要求の変動状況   |
| Change       | 変更リードタイム    | 変更対応の効率   |
| Consistency  | 矛盾検出数       | 要求間の不整合   |
| Risk         | 高リスク要求数     | リスクの把握    |
| Stability    | 要求変更率       | 要求の安定性    |

## **10.2 計算例**

### **要求品質合格率**

\\[ \frac{\text{品質チェック合格要求数}} {\text{品質チェック対象要求数}}\times100 \\]

### **トレーサビリティ充足率**

\\[ \frac{\text{必要な関連付けを満たした要求数}} {\text{関連付け対象要求数}}\times100 \\]

### **検証完了率**

\\[ \frac{\text{検証合格要求数}} {\text{検証対象要求数}}\times100 \\]

### **要求変更率**

\\[ \frac{\text{期間中に変更された要求数}} {\text{期間開始時の要求数}}\times100 \\]

ただし、要求変更率が高いからといって、必ずしも要求工学が失敗しているとは限りません。

プロジェクトの性質や要求の成熟度を踏まえて分析する必要があります。

## **10.3 メトリクス運用上の注意**

- 数値を達成すること自体を目的にしない。
- 必要なトレーサビリティ関係と不要な関係を区別する。
- 未解決の要求を隠さない。
- 検証の実施と検証合格を区別する。
- 自動検出された矛盾は人間が確認する。
- メトリクスの定義と算出方法を固定する。
- 時系列で傾向を分析する。

# **11. ConformanceとTailoring**

## **11.1 適合性の考え方**

29148では、規格への適合性を次の観点から扱います。

- Intended Usage
- Full Conformance
- Conformance to Processes
- Conformance to Information Item Content
- Tailored Conformance

特に重要なのは、プロセスへの適合と情報成果物の内容への適合を分けて評価することです。

例えば、要求定義プロセスを適切に実行していても、必要な情報成果物の内容が不足していれば、情報成果物の観点では適合しているとはいえません。

逆に、仕様書の形式が整っていても、要求の抽出・分析・検証・変更管理のプロセスが不十分であれば、要求工学全体の適切な実施とはいえません。

## **11.2 Full ConformanceとTailored Conformance**

| 項目      | Full Conformance | Tailored Conformance |
| ------- | ---------------- | -------------------- |
| 規格要求の適用 | 全面適用             | 適用内容を調整              |
| 情報成果物   | 規格に定める内容         | テーラリングした内容           |
| 適用理由    | 不要               | 必要な場合に記録             |
| 変更管理    | 通常の規格要求          | テーラリング内容も管理          |
| 適合宣言    | Full Conformance | Tailored Conformance |

重要な点として、2018年版のAnnex Cでは、情報成果物の内容に関するテーラリングが扱われています。

Annex Cの規定では、テーラリングを行った場合にFull Conformanceを主張することはできません。

### **11.2.1 Tailoringの実施方法**

テーラリングを行う場合は、次の情報を記録します。

```yaml
tailoring_id: TAILOR-001
standard:
  name: ISO/IEC/IEEE 29148
  edition: 2018
target_item: SRS
decision: MODIFIED
reason: "プロジェクト規模と開発対象に合わせた構成変更"
affected_content:
  - section: "Supporting Information"
    action: REDUCED
approved_by: ROLE-STANDARDS-BOARD
status: APPROVED
```

推奨する記録事項：

1. テーラリング対象
2. テーラリングの理由
3. 適用する要求・内容
4. 変更内容
5. 影響分析
6. 関係者の合意
7. 承認者
8. 適合性への影響
9. 再評価時期

**規格への適合を主張する場合は、単に文書の章立てを似せるだけでは不十分です。**

適用対象、適合性の種類、プロセスの実施証拠、情報成果物の内容を確認する必要があります。

# **12. 実務で使用するRequirements Information Model**

ここからは、29148を実際の開発情報管理基盤に落とし込むためのモデルを整理します。

これは規格そのものが指定するデータベーススキーマではなく、規格の概念を実装可能な情報モデルに変換した推奨設計です。

## **12.1 基本設計方針**

要求情報は、以下の要素に分離して管理することを推奨します。

| 情報要素           | 役割            |
| -------------- | ------------- |
| Need           | 解決したい問題・必要な能力 |
| Requirement    | システム等が満たすべき条件 |
| Stakeholder    | 要求の発生源・関係者    |
| Specification  | 要求をまとめた論理的な仕様 |
| Constraint     | 制約条件          |
| Assumption     | 前提条件          |
| Risk           | リスク           |
| Relationship   | 情報要素間の関係      |
| Verification   | 要求の検証         |
| Validation     | Needに対する妥当性確認 |
| Evidence       | 根拠・証跡         |
| Baseline       | 承認済み構成        |
| Change Request | 変更要求          |

これらを一つのRequirementレコードに詰め込まず、独立した情報要素として管理することで、変更・再利用・追跡・監査が容易になります。

## **12.2 Requirement Type**

要求を管理する際は、種類と階層を別々に定義します。

例えば、次のように分類します。

| Requirement Type | 内容                         |
| ---------------- | -------------------------- |
| REQ-B            | Business Requirement       |
| REQ-SH           | Stakeholder Requirement    |
| REQ-SY           | System Requirement         |
| REQ-SW           | Software Requirement       |
| REQ-F            | Functional Requirement     |
| REQ-NF           | Non-Functional Requirement |
| REQ-I            | Interface Requirement      |
| REQ-C            | Constraint Requirement     |
| REQ-SEC          | Security Requirement       |
| REQ-SAF          | Safety Requirement         |
| REQ-OPS          | Operational Requirement    |
| REQ-REG          | Regulatory Requirement     |

ただし、これらは組織内の分類例です。

特に注意したいのは、`REQ-SW`と`REQ-F`のような分類は、同じ分類軸ではないことです。

- REQ-SW：対象・階層の分類
- REQ-F：要求内容の分類

このような分類軸の混在を避けるため、実際のモデルでは次のように分離します。

```yaml
requirement_id: REQ-000001

requirement_level: SOFTWARE
requirement_category: FUNCTIONAL
requirement_subcategory: DATA_PROCESSING
```

これにより、分類の組み合わせを柔軟に扱えます。

## **12.3 Requirementのデータモデル**

推奨する基本モデル：

```yaml
requirement_id: REQ-000001

name: Order Search

statement:
  language: ja
  text: >
    システムは、指定された検索条件に一致する
    注文情報を返却すること。

classification:
  level: SOFTWARE
  category: FUNCTIONAL
  subcategory: DATA_ACCESS

subject:
  element_id: SYS-ORDER

conditions:
  - COND-001

constraints:
  - CON-001

rationale:
  - RATIONALE-001

attributes:
  priority: HIGH
  risk: MEDIUM
  status: APPROVED

verification:
  method: TEST
  criteria: "検索条件に一致する注文情報が返却されること"

provenance:
  source_ids:
    - NEED-001
  created_by: ROLE-REQUIREMENTS-ENGINEER

version: 1.0.0
```

このモデルは実務用の例です。

実際には、Requirement、Condition、Constraint、Rationale、Verificationなどを別々の情報要素として定義し、Relationshipで接続する方式が、長期運用や大規模管理に適しています。

## **12.4 YAML・JSON Schema・Markdown・SQLiteの役割分担**

要求情報を機械可読・人間可読の両方で管理するには、以下の方式を推奨します。

**YAML**

要求・情報要素のSingle Source of Truth

- 人間が編集可能
- Gitで差分管理
- 情報要素の定義

**JSON Schema**

構造・型・制約の検証

- 必須属性
- データ型
- Enum
- 参照構造

**Validation / Analysis**

品質検査・整合性・トレーサビリティ分析

**SQLite**

再構築可能な検索・分析用インデックス

- 検索
- Relationship
- 集計
- トレーサビリティ

**Markdown / HTML / PDF**

人間向けの仕様書・レビュー資料・レポート

この構成では、SQLiteは正本ではなく、YAMLなどから再生成できる派生データとして管理します。

また、Markdownの仕様書も可能な限り構造化データから生成します。

### **推奨ディレクトリ構造**

```plaintext
ap-development-information/
│
├── schemas/
│   ├── need.schema.json
│   ├── requirement.schema.json
│   ├── stakeholder.schema.json
│   ├── specification.schema.json
│   ├── relationship.schema.json
│   ├── verification.schema.json
│   └── evidence.schema.json
│
├── information-elements/
│   ├── needs/
│   ├── requirements/
│   │   ├── business/
│   │   ├── stakeholder/
│   │   ├── system/
│   │   └── software/
│   ├── stakeholders/
│   ├── constraints/
│   ├── assumptions/
│   ├── risks/
│   ├── verifications/
│   └── evidence/
│
├── specifications/
│   ├── brs/
│   ├── strs/
│   ├── syrs/
│   └── srs/
│
├── relationships/
│
├── baselines/
│
├── change-requests/
│
├── rules/
│   ├── requirement-quality/
│   ├── traceability/
│   └── consistency/
│
└── generated/
    ├── specifications/
    ├── traceability/
    └── reports/
```

この構造は一例です。情報要素の正本をどのように分割するか、Specificationを独立管理するかなどは、リポジトリの全体設計と合わせて決定します。

# **13. Requirements Quality Checklist**

要求品質を確保するための実務チェックリストを定義します。

## **13.1 個別Requirementのチェック**

| No.    | チェック項目              | 対応する品質         |
| ------ | ------------------- | -------------- |
| RQ-001 | 一意のIDが付与されている       | Identification |
| RQ-002 | 要求の必要性が説明できる        | Necessary      |
| RQ-003 | 要求の対象が明確である         | Appropriate    |
| RQ-004 | 一つの要求に一つの内容が定義されている | Singular       |
| RQ-005 | 実現可能性が評価されている       | Feasible       |
| RQ-006 | 検証方法が定義できる          | Verifiable     |
| RQ-007 | 元のNeedを正しく表している     | Correct        |
| RQ-008 | 組織の記述規約に適合している      | Conforming     |
| RQ-009 | 曖昧な用語がない            | Language       |
| RQ-010 | 条件・制約が明確である         | Language       |
| RQ-011 | 合格基準が明確である          | Verifiable     |
| RQ-012 | 根拠が記録されている          | Provenance     |

## **13.2 要求集合のチェック**

| No.    | チェック項目              | 品質                   |
| ------ | ------------------- | -------------------- |
| RS-001 | 必要な要求が網羅されている       | Complete             |
| RS-002 | 要求間に矛盾がない           | Consistent           |
| RS-003 | 重複要求が整理されている        | Consistent           |
| RS-004 | 用語・単位が統一されている       | Consistent           |
| RS-005 | 要求集合全体が実現可能である      | Feasible             |
| RS-006 | 要求集合を理解できる          | Comprehensible       |
| RS-007 | 要求集合全体でNeedを満たせる    | Able to be validated |
| RS-008 | ライフサイクル全体が考慮されている   | Complete             |
| RS-009 | TBD/TBS/TBRが管理されている | Complete             |

## **13.3 トレーサビリティチェック**

| No.    | チェック項目                  |
| ------ | ----------------------- |
| TR-001 | 必要な要求にSourceが存在する       |
| TR-002 | 要求の導出根拠が追跡できる           |
| TR-003 | 上位要求と下位要求の関係が明確である      |
| TR-004 | 要求が設計・実装に展開されている        |
| TR-005 | 要求に検証方法が関連付けられている       |
| TR-006 | 検証結果を追跡できる              |
| TR-007 | NeedからValidationまで追跡できる |
| TR-008 | 孤立した要求が検出できる            |
| TR-009 | 要求に結びつかない実装が検出できる       |
| TR-010 | 変更影響を分析できる              |

## **13.4 管理チェック**

| No.    | チェック項目                     |
| ------ | -------------------------- |
| MG-001 | Requirement Ownerが明確       |
| MG-002 | Requirement Statusが管理されている |
| MG-003 | 承認履歴が記録されている               |
| MG-004 | ベースラインが管理されている             |
| MG-005 | 変更履歴が管理されている               |
| MG-006 | 変更影響分析が実施されている             |
| MG-007 | 廃止要求が識別されている               |
| MG-008 | 根拠・証跡が保存されている              |
| MG-009 | バージョンが管理されている              |
| MG-010 | 測定結果が記録されている               |

これらを機械判定可能なルールと、人間によるレビューが必要なルールに分けて実装すると効果的です。

# **14. AIを活用したRequirements Engineering**

AIを要求工学に導入する場合、単に要求仕様書を自動生成することを目的にしてはいけません。

重要なのは、AIが要求情報の作成・分析・検証・変更管理を支援し、人間が承認と責任を担う仕組みを作ることです。

## **14.1 AIの適用領域**

| プロセス                    | AIの役割       | 人間の役割    |
| ----------------------- | ----------- | -------- |
| Business Analysis       | 課題・目的の整理    | 事業判断     |
| Stakeholder Analysis    | 関係者・関心事項の抽出 | 関係者の確認   |
| Need Elicitation        | Need候補の抽出   | Needの確認  |
| Requirements Definition | 要求候補の作成     | 要求の承認    |
| Quality Analysis        | 曖昧さ・重複の検出   | 品質判断     |
| Consistency Analysis    | 矛盾候補の検出     | 整合性判断    |
| Traceability            | 関係候補の生成     | 関係の承認    |
| Specification           | 仕様書の生成      | 内容の承認    |
| Change Management       | 変更影響候補の抽出   | 変更承認     |
| Verification            | テストケース候補の作成 | 検証の実施・判定 |

## **14.2 AIによる品質分析**

AIを利用して、以下を自動検出できます。

- 曖昧な表現
- 複数要求の混在
- 主語の欠落
- 条件の不足
- 測定基準の不足
- 要求間の矛盾候補
- 重複要求候補
- Needとの関連不足
- Verification方法の不足
- 要求の過剰な実装制約
- 不適切なRequirement Type
- トレーサビリティの欠落

ただし、AIの分析結果をそのまま正しいものとして扱ってはいけません。

AIの結果には、次の情報を付けることを推奨します。

```yaml
analysis_id: ANALYSIS-001
target_id: REQ-000001

analysis_type: REQUIREMENT_QUALITY

finding:
  category: AMBIGUOUS_TERM
  severity: WARNING
  description: "応答速度の基準が不明確"

recommendation:
  description: "応答時間と測定条件を明確にする"

evidence:
  source: REQ-000001
  location: statement

confidence: 0.94

review:
  status: PENDING
  reviewed_by: null
```

AIのConfidenceは、要求の正しさを保証するものではありません。人間の確認が必要です。

## **14.3 AIによるRequirement生成のルール**

推奨ルール：

1. 元のNeedを必ず保持する。
2. 推測によって事実を追加しない。
3. 不明な事項を明確にする。
4. 要求候補と確定要求を区別する。
5. 要求の根拠を記録する。
6. Requirements Quality Checklistを適用する。
7. Verification Methodを提案する。
8. 要求間の矛盾を検査する。
9. トレーサビリティ候補を提示する。
10. 承認されていない要求を確定扱いしない。

## **14.4 AIによるRequirements Engineeringの推奨構造**

```plaintext
Human
  |
  v
Business / Mission Analysis
  |
  v
AI-assisted Requirements Engineering
  |
  +-- Need Analysis
  |
  +-- Stakeholder Analysis
  |
  +-- Requirement Generation
  |
  +-- Requirement Quality Analysis
  |
  +-- Consistency Analysis
  |
  +-- Traceability Analysis
  |
  +-- Verification Planning
  |
  v
Human Review / Approval
  |
  v
Requirements Baseline
  |
  v
Architecture / Design / Implementation
```

AIは、要求の作成・分析・管理を支援するエージェントとして位置付け、承認権限を持つ人間と明確に分離します。

# **15. 実務への導入方法**

29148を組織やプロジェクトで使いこなすには、最初からすべてのプロセスを導入するのではなく、要求情報の構造化から始め、段階的に成熟させることを推奨します。

## **15.1 導入フェーズ**

1. **Phase 1：Requirements Engineering Foundation**
   - 要求工学の基本方針
   - 用語・定義
   - Requirement Type
   - Requirement Level
   - 要求記述規約
   - 品質チェックリスト

   成果物：Requirements Engineering Guideline
2. **Phase 2：Requirements Information Model**
   - Need
   - Requirement
   - Stakeholder
   - Specification
   - Relationship
   - Verification / Validation
   - Evidence
   - Baseline

   成果物：Requirements Model、JSON Schema
3. **Phase 3：Requirements Engineering Process**
   - Business Analysis
   - Stakeholder Analysis
   - Requirements Definition
   - Requirements Verification
   - Requirements Validation
   - Requirements Approval

   成果物：Process Definition、Workflow
4. **Phase 4：Requirements Traceability**
   - 上位・下位要求の追跡
   - 要求と設計の関連付け
   - 要求と実装の関連付け
   - 要求とテストの関連付け
   - 変更影響分析

   成果物：Traceability Model、RTM
5. **Phase 5：Requirements Management**
   - ID・Version管理
   - Status管理
   - Approval管理
   - Change Management
   - Baseline Management
   - Measurement

   成果物：Requirements Management Guideline
6. **Phase 6：Automation / AI Integration**
   - YAML検証
   - JSON Schema検証
   - 品質ルールの自動検査
   - トレーサビリティ分析
   - 仕様書生成
   - AIレビュー
   - 変更影響分析

   成果物：Requirements Engineering Platform

## **15.2 開発プロセスにおける適用**

ウォーターフォール・反復型・アジャイルのいずれでも適用できます。

| 開発方式        | 適用方法                           |
| ----------- | ------------------------------ |
| Waterfall   | フェーズごとに要求仕様とベースラインを確定          |
| Iterative   | 各反復で要求を更新・再検証                  |
| Incremental | 機能単位で要求を段階的に定義                 |
| Agile       | バックログ・ユーザーストーリー・受入条件を要求情報と関連付け |
| DevOps      | 運用要求・監視・セキュリティ・変更情報を継続管理       |

アジャイルであっても、要求の品質・追跡・変更管理を省略する必要はありません。

むしろ、短い開発サイクルの中で、要求の変更と実装・テストの関係を継続的に管理することが重要です。

# **16. よくある失敗と改善策**

| よくある失敗           | 問題            | 改善策                    |
| ---------------- | ------------- | ---------------------- |
| 要求と機能を混同         | 業務上の目的が欠落     | NeedとRequirementを分離    |
| いきなりSRSを作成       | 上位要求が不足       | BRS・StRSから段階的に定義       |
| 非機能要求を後回し        | 性能・セキュリティ不足   | 初期から品質要求を分析            |
| 要求を文章だけで管理       | 関係を追跡できない     | 構造化データを導入              |
| IDに意味を詰め込む       | 分類変更で不整合      | 不変IDと属性を分離             |
| 親子関係だけで管理        | 多対多の関係を表現できない | Relationshipを独立管理      |
| Verificationだけ実施 | Needを満たさない可能性 | Validationを実施          |
| RTMを手動管理         | 更新漏れ          | Relationshipから自動生成     |
| 変更履歴を残さない        | 過去の状態を再現できない  | Version・Baseline管理     |
| AIの出力を無条件に承認     | 誤った要求が確定      | Human Approvalを必須化     |
| 仕様書とデータを二重管理     | 内容が不一致        | Single Source of Truth |

特に避けるべきなのは、要求を単なる文書の集合として管理することです。

要求は、ライフサイクル全体を通じて関連する情報要素の集合として管理する必要があります。

# **17. AP Development Informationへの適用方針**

ここは、29148を単独の要求管理規格として導入する場合と、アプリケーション開発全体の情報管理基盤に組み込む場合で大きく異なります。

AP Development Informationでは、29148をRequirements領域の基準として位置付け、他の開発情報と統合することを推奨します。

## **17.1 全体の位置付け**

**AP Development Information**

開発情報全体の共通基盤

**Overview**

開発対象・目的

**Requirements**

ISO/IEC/IEEE 29148

**Architecture**

ISO/IEC/IEEE 42010

**Design**

設計情報

**Implementation**

実装情報

**Test**

検証・テスト

**Release**

リリース情報

**Operations**

運用情報

**Cross-cutting Information**

- Information Element
- Relationship
- Traceability
- Evidence / Provenance
- Version / Baseline
- Change Management

29148はRequirements領域の専門規格であり、AP Development Information全体の情報モデルを定義する規格ではありません。

したがって、29148の考え方を尊重しつつ、他領域との統合ルールはAP Development Information側で定義します。

## **17.2 情報要素の分類**

既存のAP Development Informationの考え方と整合させる場合、次の整理が適切です。

| AP Development Information | 29148との関係                       |
| -------------------------- | ------------------------------- |
| NEED                       | Need                            |
| REQ-B                      | Business Requirement            |
| REQ-SH                     | Stakeholder Requirement         |
| REQ-SY                     | System Requirement              |
| REQ-SW                     | Software Requirement            |
| REQ-F                      | Functional Requirement          |
| REQ-NF                     | Non-Functional Requirement      |
| UC                         | Use Case・シナリオ                   |
| BR                         | Business Rule                   |
| CON                        | Constraint                      |
| ARCH                       | Architecture                    |
| ADR                        | Architecture Decision           |
| API                        | Interface / API Specification   |
| DATA                       | Data Specification              |
| TEST                       | Verification / Test Information |

この分類はAP側の情報要素モデルであり、29148が直接規定している情報要素の一覧ではありません。

また、BRS・StRS・SyRS・SRSはRequirement TypeではなくSpecificationとして扱います。

例えば、BRSという文書に含まれる要求を、別々のRequirement Information Elementとして識別できます。

## **17.3 特に重要な設計判断**

以下の分離を維持することを推奨します。

| 分離対象                                 | 理由                 |
| ------------------------------------ | ------------------ |
| Need / Requirement                   | ニーズと要求を混同しない       |
| Requirement / Specification          | 情報要素と文書・ビューを分離     |
| Requirement Type / Level             | 分類軸と階層を分離          |
| Requirement / Relationship           | 要求内容と関係を分離         |
| Relationship / Traceability Analysis | 関係データと分析結果を分離      |
| Verification / Validation            | 要求の品質とNeedの達成を分離   |
| Status / Approval                    | 作業状態と承認状態を分離       |
| Version / Baseline                   | 個別の改訂と承認済み構成を分離    |
| Fact / Derived / Semantic Derived    | 事実・導出結果・意味的分析結果を区別 |

特に、Evidence・Provenance・Confidenceを横断的な管理要素とすることは、AIによる要求生成・分析を導入する場合にも重要です。

# **18. 29148を使いこなすための最終的な推奨原則**

これまでの内容を、実務で守るべき原則としてまとめます。

## **18.1 Requirements Engineeringの原則**

1. 要求はNeedから導出する。
2. NeedとRequirementを明確に区別する。
3. Stakeholderを網羅的に識別する。
4. 要求の対象と抽象度を明確にする。
5. 要求は必要・適切・単一・実現可能・検証可能・正確・規約適合にする。
6. 要求集合は完全・一貫・実現可能・理解可能・妥当性確認可能にする。
7. 機能要求だけでなく品質・運用・ライフサイクル要求も定義する。
8. 要求のVerificationとValidationを分ける。
9. IterationとRecursionを適用する。
10. 要求をライフサイクル全体で管理する。

## **18.2 Information Managementの原則**

1. 要求に不変のIDを付与する。
2. 要求を構造化データで管理する。
3. RequirementとSpecificationを分離する。
4. Requirement TypeとRequirement Levelを分離する。
5. Relationshipを独立した情報要素として管理する。
6. 多対多の関係を表現できるようにする。
7. 要求の根拠とEvidenceを保存する。
8. 要求のVersionとBaselineを管理する。
9. 変更影響分析を実施する。
10. 仕様書とトレーサビリティ表を生成可能にする。

## **18.3 Quality Managementの原則**

1. 個別要求の品質を評価する。
2. 要求集合全体の品質を評価する。
3. 自動チェックと人間のレビューを組み合わせる。
4. 検証方法と合格基準を要求と関連付ける。
5. 未解決事項を明示する。
6. 要求の矛盾・重複を検出する。
7. メトリクスで品質を測定する。
8. 変更後に影響を受ける要求を再評価する。

## **18.4 AI活用の原則**

1. AIは要求の作成・分析・検証を支援する。
2. AIが生成した情報には出典・根拠を付ける。
3. AIの推測と確定した事実を区別する。
4. AIの分析結果にはConfidenceを付ける。
5. AIの提案と承認済み情報を区別する。
6. 重要な要求変更にはHuman Approvalを適用する。
7. AIの分析履歴を保存する。
8. AIによる自動変更の範囲を制限する。

# **19. 参考資料・調査資料**

規格の正確な適合性判断には、正式な規格本文を一次資料として使用してください。以下のWeb公開情報は、規格の概要・構成・関連情報の調査に使用した資料です。規格本文の代替ではありません。

## **19.1 主要な一次資料**

[image](https://www.google.com/s2/favicons?domain=https://www.iso.org\&sz=32)

**ISO — International Organization for Standardization**

- [ISO/IEC/IEEE 29148:2018 — Edition 2](https://www.iso.org/standard/72089.html?utm_source=chatgpt.com)
- [ISO/IEC/IEEE DIS 29148 — Edition 3](https://www.iso.org/standard/94091.html?utm_source=chatgpt.com)
- [ISO/IEC/IEEE 15288](https://standards.ieee.org/ieee/15288/10424/?utm_source=chatgpt.com)

  [image](https://www.google.com/s2/favicons?domain=https://www.iec.ch\&sz=32)

  **IEC — International Electrotechnical Commission**
- [IEC — ISO/IEC/IEEE 29148:2018](https://webstore.iec.ch/en/publication/64315?utm_source=chatgpt.com)

  [image](https://www.google.com/s2/favicons?domain=https://standards.ieee.org\&sz=32)

  **IEEE Standards Association**
- [IEEE — 29148-2018](https://standards.ieee.org/ieee/29148/6937/?utm_source=chatgpt.com)

## **19.2 規格の構成・要求品質・実務解説**

- [ISO/IEC/IEEE 29148:2018 — Contents and Structure](https://standards.iteh.ai/catalog/standards/iso/8cf2bc2b-8b5e-4907-a82a-d1c5676c9e85/iso-iec-ieee-29148-2018?utm_source=chatgpt.com)
- [29148 — Individual Requirement Characteristics](https://previewnorm.com/iec/ISO%20IEC%20IEEE%2029148-2018%20PDF.pdf?utm_source=chatgpt.com#page=20)
- [29148 — Requirements Set Characteristics](https://previewnorm.com/iec/ISO%20IEC%20IEEE%2029148-2018%20PDF.pdf?utm_source=chatgpt.com#page=21)
- [29148 — Requirement Language Criteria](https://previewnorm.com/iec/ISO%20IEC%20IEEE%2029148-2018%20PDF.pdf?utm_source=chatgpt.com#page=22)
- [29148 — Requirements Management](https://www.normsplash.com/Samples/ISO/126691267/ISO-IEC-IEEE-29148-2018-en-2.pdf?utm_source=chatgpt.com#page=2)
- [29148 — Annex C: Tailoring Policies](https://byui-cse.github.io/cse372-course/Reading/CSE372Week10-IEEE.pdf?utm_source=chatgpt.com#page=97)

# **20. 最終的な文書体系への提案**

今回の調査結果を、単一の巨大な文書にまとめて終わらせるよりも、実務で参照・更新・検証できる複数のガイドラインに分割することを推奨します。

特に、すでに検討している`app-dev-standard`の文書体系では、以下の構成が適しています。

## **ISO/IEC/IEEE 29148 Documentation Set**

**1. Requirements Engineering Guideline**

最上位ガイドライン

規格の概要、基本原則、プロセス、情報成果物、適合性、実務適用方針を定義。

**2. Requirements Model**

Requirement、Need、Stakeholder、Specification、属性、Relationship、ライフサイクルを定義。

**3. Requirements Quality Checklist**

個別要求・要求集合・仕様書の品質基準とレビュー方法を定義。

**4. Requirements Traceability Guideline**

要求の導出・割当て・実現・検証・妥当性確認と影響分析を定義。

**5. Requirements Implementation Guideline**

要求からArchitecture・Design・Implementation・Testへの展開方法を定義。

**6. Requirements Management Guideline**

ID、Version、Status、Approval、Change、Baseline、Measurementを定義。

**7. Requirements AI Integration Guideline**

AIによる要求生成・分析・品質評価・承認・証跡管理を定義。

推奨するファイル配置は次のとおりです。

```plaintext
docs/
└── references/
    └── iso-iec-ieee-29148/
        │
        ├── iso-iec-ieee-29148-requirements-engineering-guideline.md
        │
        ├── iso-iec-ieee-29148-requirements-model.md
        │
        ├── iso-iec-ieee-29148-quality-checklist.md
        │
        ├── iso-iec-ieee-29148-traceability-guideline.md
        │
        ├── iso-iec-ieee-29148-implementation-guideline.md
        │
        ├── iso-iec-ieee-29148-management-guideline.md
        │
        └── iso-iec-ieee-29148-ai-integration-guideline.md
```

### **各文書の責務**

| 文書                       | 定義すること         | 重複させないこと         |
| ------------------------ | -------------- | ---------------- |
| Engineering Guideline    | 全体原則・プロセス・適用方針 | 詳細スキーマ           |
| Requirements Model       | 情報構造・属性・関係     | 作業手順             |
| Quality Checklist        | 品質評価基準         | データモデルの再定義       |
| Traceability Guideline   | 関係・追跡・影響分析     | Requirementの基本定義 |
| Implementation Guideline | 要求から実装への展開     | AIの実行制御          |
| Management Guideline     | 変更・承認・構成管理     | 要求記述規約           |
| AI Integration Guideline | AIの適用・制御・証跡    | 人間の承認責任          |

この構成では、Requirements Engineering Guidelineを最上位の実践ガイドラインとし、他の文書はそれを具体化する下位ガイドラインとして管理します。

## **21. 総括**

ISO/IEC/IEEE 29148を本当に使いこなすために重要なのは、次の3点です。

**第一に、要求を正しく定義すること。**

Needを理解し、Stakeholderを識別し、適切な抽象度で要求を定義し、個別要求と要求集合の品質を確保することです。

**第二に、要求をライフサイクル全体で管理すること。**

要求を作成して終わりにせず、設計・実装・テスト・運用・変更まで追跡可能にすることです。

**第三に、要求を構造化された情報として管理すること。**

要求仕様書を単なる文書ではなく、Requirement・Relationship・Evidence・Baselineなどから構成される情報成果物として扱うことです。

この3点を実現することで、29148は単なる要求仕様書作成の規格ではなく、アプリケーション開発全体の品質・整合性・トレーサビリティを支える基盤になります。

**次期規格についての重要な補足**

2026年12月28日時点で、ISO公式ページではEdition 3のDISが投票終了段階（40.60）として表示されています。2018年版は現行の発行済み規格ですが、次期版への移行を見据えて、社内ガイドラインには規格版・参照条項・適用差分を管理できる仕組みを設けることを推奨します。

[image](https://www.google.com/s2/favicons?domain=https://www.iso.org\&sz=32)

Requirements engineering+1



**今回のガイドラインの位置付けとしては、ISO/IEC/IEEE 29148:2018への適合を意識したRequirements Engineeringの上位実践指針とし、Requirements Model・Quality Checklist・Traceability・Implementationを独立した下位文書として整備する方針が適切です。**

次の作業では、この方針を基準に、既存の`iso-iec-ieee-29148-requirements-engineering-guideline.md`を今回の内容と整合させ、リポジトリにそのまま配置できる完成版へ仕上げることができます。