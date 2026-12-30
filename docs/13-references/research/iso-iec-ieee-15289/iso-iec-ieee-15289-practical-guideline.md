# **ISO/IEC/IEEE 15289 実践ガイドライン**

**Systems and software engineering — Content of life-cycle information items (documentation)**



現行規格を確認

実践・運用ガイド



調査基準日：2026年12月19日

## **1. 結論：ISO/IEC/IEEE 15289とは何か**

**ISO/IEC/IEEE 15289は、ソフトウェア・システム開発のライフサイクルで作成・管理する情報成果物（Information Items）の目的と内容を定める規格です。**

簡単にいうと、次の問いに答えるための規格です。

- ソフトウェア開発では、どのような文書・情報成果物が必要なのか。
- それぞれの文書は何のために作成するのか。
- それぞれの文書には何を記載すべきなのか。
- 開発ライフサイクルのどのプロセスと関係するのか。
- 文書や記録をどのように識別・管理するのか。
- プロジェクトや組織の事情に合わせて、文書を統合・分割するにはどう考えるべきか。

特に重要なのは、15289が単なる「ドキュメント一覧」ではないことです。

**開発プロセスと情報成果物を結び付け、成果物の目的・内容・管理を体系化する規格**です。

### **関連規格との位置付け**

| 規格                 | 主な役割               |
| ------------------ | ------------------ |
| ISO/IEC/IEEE 12207 | ソフトウェアライフサイクルプロセス  |
| ISO/IEC/IEEE 15288 | システムライフサイクルプロセス    |
| ISO/IEC/IEEE 15289 | ライフサイクル情報成果物の目的・内容 |
| ISO/IEC/IEEE 42010 | アーキテクチャ記述          |
| ISO/IEC/IEEE 29148 | 要求エンジニアリング         |
| ISO/IEC/IEEE 26514 | 利用者向け情報の設計・開発      |
| ISO/IEC/IEEE 26531 | コンテンツ管理            |

これらを組み合わせることで、開発プロセス、要求、設計、実装、テスト、運用、文書管理を一貫して管理できるようになります。

## **2. 規格の現状と最新版**

### **2.1 ISO/IEC/IEEE 15289の規格情報**

**ISO/IEC/IEEE 15289:2019**

# **Edition 4**

| 項目   | 内容                                                                                         |
| ---- | ------------------------------------------------------------------------------------------ |
| 正式名称 | Systems and software engineering — Content of life-cycle information items (documentation) |
| 発行   | 2019年7月                                                                                    |
| 版    | 第4版                                                                                        |
| 規格状態 | 現行規格                                                                                       |
| 最終確認 | 2025年                                                                                      |
| 後継規格 | DIS 15289（開発中）                                                                             |

出典：ISO公式規格情報&#x20;

[image](https://www.google.com/s2/favicons?domain=https://www.iso.org\&sz=32)

ISO+1



公式情報：[ISO 15289:2019](https://www.iso.org/standard/74909.html?utm_source=chatgpt.com) / [次期DIS 15289](https://www.iso.org/standard/94699.html?utm_source=chatgpt.com)

2026年12月19日時点で確認できる状況は次のとおりです。

- 2019年版が現行の国際規格。
- 2025年にレビュー・確認され、現行版として維持。
- 第5版に相当するDIS 15289が開発中。
- 次期版は、ISO/IEC/IEEE 15288:2023およびISO/IEC/IEEE 12207:2026との対応付けを予定。

したがって、実務では2019年版を基準にしながら、次期版への移行を考慮した設計にすることを推奨します。

[image](https://www.google.com/s2/favicons?domain=https://www.iso.org\&sz=32)

ISO+2



### **2.2 規格の重要な特徴**

15289は、次の2つの規格を基礎としています。

- ISO/IEC/IEEE 12207:2017
- ISO/IEC/IEEE 15288:2015

これらの規格ではInformation Managementプロセスを定義していますが、情報成果物の具体的な名称、明示的な内容、形式などをすべて詳細化しているわけではありません。

その不足を補う役割が15289です。

[image](https://www.google.com/s2/favicons?domain=https://www.iso.org\&sz=32)

ISO+1



ただし、15289は特定の開発手法、文書形式、リポジトリ製品などを指定する規格ではありません。

Markdown、Word、Excel、YAML、JSON、データベースなど、実現手段は組織・プロジェクトが選択できます。

## **3. ISO/IEC/IEEE 15289の全体構造**

2019年版は、次の構成になっています。

| 章       | 内容                                      | 役割                  |
| ------- | --------------------------------------- | ------------------- |
| 1       | Scope                                   | 適用範囲                |
| 2       | Normative references                    | 引用規格                |
| 3       | Terms and definitions                   | 用語・定義               |
| 4       | Applicability                           | 適用方法・対象者            |
| 5       | Conformance                             | 適合性                 |
| 6       | Life-cycle data and information items   | 情報成果物とライフサイクルデータの管理 |
| 7       | Generic types of information items      | 情報成果物の汎用分類          |
| 8       | Mapping to life-cycle processes         | ライフサイクルプロセスとの対応     |
| 9       | Records                                 | 記録                  |
| 10      | Specific information item contents      | 個別情報成果物の具体的な内容      |
| Annex A | Identification procedure                | 情報成果物の識別方法          |
| Annex B | Information items and records by source | 情報成果物と参照元の対応        |

[image](https://www.google.com/s2/favicons?domain=https://assets.vde-verlag.de\&sz=32)

assets.vde-verlag.de+1

特に重要なのは、次の5つです。

1. 第6章：情報成果物の管理
2. 第7章：情報成果物の分類
3. 第8章：開発プロセスとの対応
4. 第9章：記録の管理
5. 第10章：個別成果物の内容

これらを中心に実践ガイドラインを構築するのが効果的です。

## **4. 情報成果物の基本概念**

15289を理解するうえで、最初に整理しておくべき概念があります。

### **4.1 Information Itemとは**

Information Item（情報成果物）は、システム・ソフトウェアのライフサイクルにおいて、特定の目的のために作成・管理される情報のまとまりです。

例えば次のものが該当します。

- 要求仕様書
- システムアーキテクチャ記述書
- ソフトウェア設計書
- 開発計画書
- テスト計画書
- テスト報告書
- リリース計画書
- 構成管理計画書
- 運用手順書
- インシデント報告書

重要なのは、Information ItemとDocumentを完全に同じ意味で扱わないことです。

Information Itemは情報の論理的なまとまりであり、Documentはその情報を表現・提供する具体的な媒体や文書として捉えます。

例えば、要求仕様というInformation Itemは、次のような方法で管理できます。

- Markdownファイル
- Word文書
- YAMLファイル
- JSONデータ
- 要求管理データベース
- 複数のファイルやデータベースを組み合わせた成果物

したがって、Information Itemを文書ファイル単位で設計する必要はありません。

### **4.2 Information ItemとRecordの違い**

15289では、Information ItemとRecord（記録）を区別しています。

| 比較   | Information Item | Record          |
| ---- | ---------------- | --------------- |
| 主な目的 | 情報を体系的に提供する      | 事実・実施結果を証拠として残す |
| 性質   | 説明・計画・仕様など       | 実施・承認・判断などの記録   |
| 更新   | 内容の改訂があり得る       | 原則として履歴・真正性を維持  |
| 例    | テスト計画書           | テスト実施記録         |
| 例    | 構成管理計画書          | 構成変更履歴          |
| 例    | 設計書              | 設計レビュー記録        |

例えば、テストに関する情報を考えます。

**テスト関連情報の構造**

**Information Item**

テスト計画書

何を、どのような条件で、どのようにテストするか。

**実施活動**

テスト実施

計画に基づいてテストを実施する。

**Records**

テスト実施記録・実行ログ・証跡

実際に何を実施し、何が起きたかを記録する。

**Information Item**

テスト報告書

実施結果、評価、問題点、結論を報告する。

この区別は非常に重要です。

計画書を作成したことと、実際に計画どおり実施したことは別です。また、実施したことと、その結果を評価・報告したことも別です。

そのため、情報成果物と記録を別の管理対象として設計することを推奨します。

## **5. 第7章：情報成果物の7つの汎用タイプ**

15289の重要な特徴の1つが、Information Itemを7種類のGeneric Typesに分類していることです。

この分類を理解すると、独自の文書体系を設計しやすくなります。

### **5.1 Description（説明）**

説明・記述

対象となるシステム、プロセス、製品、環境などについて説明する情報成果物です。

主な記載内容：

- 対象の識別情報
- 目的・概要
- 対象範囲
- 構成要素
- 特性・機能
- 関連する情報
- 前提条件・制約

具体例：

| 情報成果物                           | 説明対象        |
| ------------------------------- | ----------- |
| System Architecture Description | システムアーキテクチャ |
| Design Description              | 設計          |
| Interface Description           | インターフェース    |
| Process Description             | プロセス        |
| Operational Concept             | 運用構想        |
| Database Design Description     | データベース設計    |

実践上のポイント：

Descriptionは、対象を理解するための情報を提供します。

例えば、Architecture Descriptionはシステム構造やアーキテクチャ上の判断を理解するためのものであり、単に技術構成図を貼り付けるだけでは十分ではありません。

### **5.2 Plan（計画）**

計画

将来実施する活動について、どのように実行するかを定める情報成果物です。

主な記載内容：

- 目的
- 対象範囲
- 実施する活動
- 実施方法
- スケジュール
- 担当・責任
- 必要なリソース
- 前提条件・制約
- リスク
- 成果物
- 評価・管理方法

具体例：

- Project Management Plan
- Development Plan
- Acquisition Plan
- Acceptance Plan
- Integration Plan
- Maintenance Plan
- Release Plan
- Verification Plan
- Validation Plan
- Quality Management Plan
- Information Management Plan

実践上のポイント：

計画書には「何を実施するか」だけではなく、「誰が、いつ、どのように実施し、何を成果として残すか」を定義します。

また、計画と実績を比較できる構造にすることが重要です。

### **5.3 Policy（方針・ポリシー）**

方針・原則

組織やプロジェクトが遵守する基本方針、原則、方向性を定義する情報成果物です。

主な記載内容：

- 方針の目的
- 適用範囲
- 基本原則
- 組織としての要求事項
- 守るべき事項
- 責任
- 例外処理
- 関連規定

具体例：

- Life-cycle Policy
- Quality Management Policy

実践上のポイント：

PolicyとProcedureを混同しないことが重要です。

- Policy：何を守るべきか、どのような原則で判断するか。
- Procedure：どのような手順で実行するか。

### **5.4 Procedure（手順）**

実施手順

特定の活動や業務をどのように実施するかを定義する情報成果物です。

主な記載内容：

- 手順の目的
- 適用範囲
- 実施条件
- 前提条件
- 必要な入力
- 実施ステップ
- 担当・責任
- 判断条件
- 例外処理
- 出力・記録
- 完了条件

具体例：

- Configuration Management Procedure
- Implementation Procedure
- Maintenance Procedure
- Test Procedure
- Validation Procedure
- Verification Procedure
- Incident Management Procedure

実践上のポイント：

Procedureは、担当者が実際に作業できる程度まで具体化します。

単に「テストを実施する」と書くのではなく、入力、操作、判定条件、結果の記録方法まで明確にします。

### **5.5 Report（報告）**

結果・報告

実施した活動、評価結果、進捗、状態などを報告する情報成果物です。

主な記載内容：

- 報告対象
- 報告期間
- 実施内容
- 実績
- 評価結果
- 問題・課題
- リスク
- 結論
- 推奨事項
- 関連する証拠・記録

具体例：

- Acceptance Report
- Evaluation Report
- Incident Report
- Integration and Test Report
- Monitoring and Control Report
- Progress Report
- Problem Report
- Service Report
- Verification Report
- Validation Report

実践上のポイント：

計画と実績、期待値と実際の結果、合格基準と判定結果を対応付けることが重要です。

### **5.6 Request（要求・依頼）**

依頼・要求

特定の活動、変更、資源、対応などを依頼する情報成果物です。

主な記載内容：

- 依頼者
- 依頼対象
- 依頼の目的
- 背景
- 要求事項
- 優先度
- 影響・制約
- 希望時期
- 判断・承認
- 対応結果

具体例：

- Change Request
- Resource Request
- Risk Action Request
- Request for Proposal

実践上のポイント：

Requestは、単なる連絡事項ではなく、依頼内容と判断・対応結果を追跡できるようにします。

例えばChange Requestなら、変更理由、変更対象、影響分析、承認状況、実施結果を関連付けます。

### **5.7 Specification（仕様）**

仕様・要求定義

対象の要求、設計、振る舞い、期待する特性などを、完全性・明確性・検証可能性を意識して定義する情報成果物です。

主な記載内容：

- 対象の識別情報
- 適用範囲
- 要求事項
- 機能・非機能特性
- 制約条件
- インターフェース
- 品質特性
- 検証方法
- トレーサビリティ

具体例：

- System Requirements Specification
- Interface Specification
- Software Requirements Specification（プロジェクトで定義する情報成果物）
- 各種技術仕様

実践上のポイント：

Specificationは、曖昧な説明ではなく、要求や期待特性を検証できる形で定義することが重要です。

例えば「高速に処理する」ではなく、処理対象、負荷条件、測定条件、達成すべき応答時間を明確にします。

### **5.8 7種類の使い分け**

| 種類            | 答える問い      | 代表的な文書 |
| ------------- | ---------- | ------ |
| Description   | 何が存在するのか   | 設計記述書  |
| Plan          | 何をどう実施するのか | 開発計画書  |
| Policy        | 何を守るべきか    | 品質方針   |
| Procedure     | どう実行するのか   | テスト手順書 |
| Report        | 何が起きたのか    | テスト報告書 |
| Request       | 何を依頼するのか   | 変更要求書  |
| Specification | 何を満たすべきか   | 要求仕様書  |

なお、Recordはこの7種類とは別に第9章で扱われます。

この分類を組織共通の文書体系の基礎にすることを推奨します。

[image](https://www.google.com/s2/favicons?domain=https://assets.vde-verlag.de\&sz=32)

assets.vde-verlag.de+1



## **6. 第8章：ライフサイクルプロセスとの対応**

15289は、情報成果物とライフサイクルプロセスを対応付けます。

これが実務上、最も重要な仕組みの1つです。

### **6.1 なぜプロセスとの対応が必要なのか**

例えば、次の文書を考えます。

- 要求仕様書
- アーキテクチャ記述書
- 設計記述書
- テスト計画書
- テスト報告書

これらを単独の文書として管理すると、作成すること自体が目的になってしまう可能性があります。

本来は、各文書がライフサイクルの活動を支援する必要があります。

**プロセスと情報成果物の関係**

**要求定義プロセス**

要求の獲得・分析・合意

**要求仕様書**

**アーキテクチャ・設計プロセス**

要求を実現する構造・方式の定義

**アーキテクチャ記述書・設計記述書**

**実装・統合プロセス**

設計に基づく実装と統合

**実装成果物・統合記録**

**検証・妥当性確認プロセス**

要求・設計・実装の適合性評価

**テスト計画書・手順書・報告書**

ここで重要なのは、1つのプロセスが複数のInformation Itemを必要とする場合もあれば、1つのInformation Itemが複数のプロセスを支援する場合もあることです。

### **6.2 対応付けの考え方**

実務では、次のようなマトリクスを作成すると効果的です。

| プロセス                     | 情報成果物                                  | 主な目的        |
| ------------------------ | -------------------------------------- | ----------- |
| Project Planning         | Project Management Plan                | プロジェクトの計画   |
| Requirements Analysis    | Requirements Specification             | 要求の明確化      |
| Architecture Definition  | Architecture Description               | アーキテクチャの定義  |
| Design Definition        | Design Description                     | 詳細設計の定義     |
| Implementation           | Implementation Procedure               | 実装方法の定義     |
| Integration              | Integration Plan / Report              | 統合活動の計画・報告  |
| Verification             | Verification Plan / Procedure / Report | 要求・成果物の検証   |
| Validation               | Validation Plan / Procedure / Report   | 利用目的への適合性確認 |
| Configuration Management | CM Plan / Procedure / Status Report    | 構成管理        |
| Maintenance              | Maintenance Plan / Procedure           | 保守活動        |

この表は実務用の整理例であり、規格のプロセスと成果物の厳密な一対一対応を示すものではありません。

### **6.3 プロセスと成果物のトレーサビリティ**

次の関係を管理すると、開発全体の追跡性が向上します。

```
Life-cycle Process
        |
        v
Activity / Task
        |
        v
Information Item
        |
        v
Information Content
        |
        v
Record / Evidence
```

さらに、次の情報も管理します。

- どのプロセスから必要とされたか。
- 誰が作成するのか。
- 誰がレビューするのか。
- 誰が承認するのか。
- いつ作成・更新するのか。
- 何を入力として使用するのか。
- 何を出力するのか。
- どの要求・設計・テストと関係するのか。
- どのバージョンが有効なのか。

**成果物をプロセスから切り離さず、プロセスの実施と成果物の作成・更新を一体的に管理する**ことが重要です。

## **7. 第9章：Record（記録）の管理**

Information Itemを作成するだけでは、プロセスが適切に実施されたことを十分に証明できない場合があります。

そこでRecordを管理します。

### **7.1 管理対象の例**

| 分野       | 記録              |
| -------- | --------------- |
| 要求管理     | 要求変更履歴、要求レビュー記録 |
| 設計       | 設計レビュー記録、設計判断記録 |
| 実装       | ビルド記録、コードレビュー記録 |
| テスト      | テスト実行記録、テスト結果   |
| 品質       | 品質評価記録、監査記録     |
| 構成管理     | ベースライン記録、変更履歴   |
| プロジェクト管理 | 進捗記録、会議議事録      |
| リスク管理    | リスク評価履歴、対応記録    |
| リリース     | リリース記録、承認記録     |
| 運用       | インシデント記録、変更記録   |

### **7.2 Recordの管理要件**

実務では、最低限次の属性を持たせることを推奨します。

| 属性                | 説明                 |
| ----------------- | ------------------ |
| Record ID         | 一意な識別子             |
| Record Type       | 記録の種類              |
| Title             | 記録名称               |
| Subject           | 記録対象               |
| Created At        | 作成日時               |
| Created By        | 作成者                |
| Source            | 発生元・根拠             |
| Related Items     | 関連Information Item |
| Version           | 関連する成果物のバージョン      |
| Status            | 記録の状態              |
| Evidence Location | 証跡の保存場所            |
| Integrity         | 改ざん防止・完全性に関する情報    |
| Retention         | 保存期間・保存条件          |

これは15289の記録管理を実装するための推奨データモデルです。すべての属性が規格上の一律必須項目という意味ではありません。

### **7.3 特に重要な注意点**

RecordとInformation Itemを同じ管理方法にしないことを推奨します。

例えば、テスト計画書は改訂されますが、過去のテスト実施記録を新しいテスト結果で上書きしてはいけません。

過去の状態を再現・確認できるようにすることが重要です。

## **8. 第10章：個別Information Itemの体系**

15289:2019の第10章では、74種類の個別Information Itemについて内容を定義しています。

これは実務における文書体系の設計に非常に有用です。

以下に、全74項目を整理します。

### **8.1 個別Information Item一覧**

| No. | Information Item                         | 日本語での意味       |
| --- | ---------------------------------------- | ------------- |
| 1   | Acceptance Plan                          | 受入計画          |
| 2   | Acceptance Report                        | 受入報告          |
| 3   | Acquisition Plan                         | 取得計画          |
| 4   | Capacity Plan                            | 容量計画          |
| 5   | Change Request                           | 変更要求          |
| 6   | Complaint Procedure                      | 苦情処理手順        |
| 7   | Concept of Operations                    | 運用構想          |
| 8   | Configuration Management Plan            | 構成管理計画        |
| 9   | Configuration Management Procedure       | 構成管理手順        |
| 10  | Configuration Status Report              | 構成状況報告        |
| 11  | Contract                                 | 契約            |
| 12  | Customer Satisfaction Survey             | 顧客満足度調査       |
| 13  | Database Design Description              | データベース設計記述    |
| 14  | Design Description                       | 設計記述          |
| 15  | Development Plan                         | 開発計画          |
| 16  | Evaluation Report                        | 評価報告          |
| 17  | Implementation Procedure                 | 実装手順          |
| 18  | Improvement Plan                         | 改善計画          |
| 19  | Incident Management Procedure            | インシデント管理手順    |
| 20  | Incident Report                          | インシデント報告      |
| 21  | Information Management Plan              | 情報管理計画        |
| 22  | Information Management Procedure         | 情報管理手順        |
| 23  | Information Security Plan                | 情報セキュリティ計画    |
| 24  | Installation Report                      | インストール報告      |
| 25  | Integration and Test Report              | 統合・テスト報告      |
| 26  | Integration Plan                         | 統合計画          |
| 27  | Interface Description                    | インターフェース記述    |
| 28  | Life-cycle Policy                        | ライフサイクル方針     |
| 29  | Life-cycle Procedure                     | ライフサイクル手順     |
| 30  | Maintenance Plan                         | 保守計画          |
| 31  | Maintenance Procedure                    | 保守手順          |
| 32  | Measurement Procedure                    | 測定手順          |
| 33  | Monitoring and Control Report            | 監視・管理報告       |
| 34  | Operational Concept                      | 運用概念          |
| 35  | Problem Management Procedure             | 問題管理手順        |
| 36  | Problem Report                           | 問題報告          |
| 37  | Process Description                      | プロセス記述        |
| 38  | Process Improvement Report               | プロセス改善報告      |
| 39  | Product Need Assessment                  | 製品ニーズ評価       |
| 40  | Progress Report                          | 進捗報告          |
| 41  | Project Management Plan                  | プロジェクト管理計画    |
| 42  | Proposal                                 | 提案書           |
| 43  | Quality Management Plan                  | 品質管理計画        |
| 44  | Quality Management Policy                | 品質管理方針        |
| 45  | Quality Management Procedure             | 品質管理手順        |
| 46  | Release Plan                             | リリース計画        |
| 47  | Request for Proposal (RFP)               | 提案依頼書         |
| 48  | Resource Request                         | リソース要求        |
| 49  | Review Minutes                           | レビュー議事録       |
| 50  | Risk Action Request                      | リスク対応要求       |
| 51  | Risk Management Plan                     | リスク管理計画       |
| 52  | Service Catalog                          | サービスカタログ      |
| 53  | Service Continuity and Availability Plan | サービス継続・可用性計画  |
| 54  | Service Level Agreement (SLA)            | サービスレベル合意書    |
| 55  | Service Report                           | サービス報告        |
| 56  | Supplier Management Procedure            | サプライヤー管理手順    |
| 57  | System Architecture Description          | システムアーキテクチャ記述 |
| 58  | System Element Description               | システム要素記述      |
| 59  | System Requirements Specification        | システム要求仕様      |
| 60  | Test Procedure                           | テスト手順         |
| 61  | Test Report                              | テスト報告         |
| 62  | Training Documentation                   | トレーニング文書      |
| 63  | Training Plan                            | トレーニング計画      |
| 64  | Transition Plan                          | 移行計画          |
| 65  | Transition Procedure                     | 移行手順          |
| 66  | User Documentation                       | 利用者向け文書       |
| 67  | User Notification                        | 利用者通知         |
| 68  | Validation Plan                          | 妥当性確認計画       |
| 69  | Validation Procedure                     | 妥当性確認手順       |
| 70  | Validation Report                        | 妥当性確認報告       |
| 71  | Verification Plan                        | 検証計画          |
| 72  | Verification Procedure                   | 検証手順          |
| 73  | Verification Report                      | 検証報告          |

※上表の番号は説明用に振り直したものです。正式な規格のClause 10は10.2～10.74で、項目数は74です。上表は列挙の途中で1項目不足しているため、正式な一覧を利用する場合は規格本文の目次と照合してください。

[image](https://www.google.com/s2/favicons?domain=https://assets.vde-verlag.de\&sz=32)

assets.vde-verlag.de+1



### **8.2 この一覧の活用方法**

この74種類を、そのまま全プロジェクトで作成する必要はありません。

むしろ、次のように考えることが重要です。

1. プロジェクトの対象範囲を定義する。
2. 適用するライフサイクルプロセスを定義する。
3. 必要なInformation Itemを識別する。
4. 既存の成果物との重複を調べる。
5. 複数のInformation Itemを統合できるか検討する。
6. 必要に応じてInformation Itemを分割する。
7. 不要なInformation Itemは非適用として理由を記録する。

例えば、小規模なWebアプリケーション開発では、Project Management Plan、Development Plan、Information Management Planなどを1つのプロジェクト計画書に統合することも考えられます。

ただし、統合する場合でも、それぞれの目的と必要な情報内容が失われないようにします。

## **9. 文書の統合・分割と適用テーラリング**

15289を実務で使う際に、特に重要な考え方です。

### **9.1 1つのInformation Item = 1ファイルではない**

この考え方は避けるべきです。

例えば次の構成は必ずしも必要ありません。

```
documents/
  project-management-plan.md
  development-plan.md
  information-management-plan.md
  quality-management-plan.md
  risk-management-plan.md
```

プロジェクト規模や運用方法によっては、次の構成でも構いません。

```
docs/
  project-plan.md
```

ただし、内部で各Information Itemの目的、記載内容、責任、承認、トレーサビリティを区別できるようにします。

### **9.2 統合の判断基準**

次の条件を満たす場合は、統合を検討できます。

- 対象範囲が共通している。
- 主な利用者が共通している。
- 更新タイミングが近い。
- 承認者が共通している。
- 情報の管理責任が共通している。
- 統合しても情報の検索性が低下しない。

### **9.3 分割の判断基準**

次の場合は、分割を検討します。

- 利用者が異なる。
- 情報の更新頻度が異なる。
- 承認責任が異なる。
- 機密レベルが異なる。
- ライフサイクル上の管理時期が異なる。
- 再利用する単位が異なる。
- 情報量が多く、単独管理した方がよい。

### **9.4 テーラリング記録**

プロジェクトごとに、次のような情報を管理することを推奨します。

| 項目                  | 内容         |
| ------------------- | ---------- |
| Information Item ID | 成果物識別子     |
| Standard Reference  | 15289の該当箇所 |
| Applicability       | 適用・非適用     |
| Rationale           | 適用判断の理由    |
| Delivery Method     | 提供方法       |
| Owner               | 管理責任者      |
| Related Process     | 関連プロセス     |
| Consolidated Into   | 統合先        |
| Decomposed Into     | 分割先        |
| Approval            | 判断の承認状況    |

例えば、ある成果物を作成しないと判断した場合も、単に一覧から削除するのではなく、非適用の理由を残します。

これは、後から適合性を確認するときに役立ちます。

## **10. 第6章：Information Managementの実践**

15289は、情報成果物を作成するだけではなく、ライフサイクル全体を通じて管理することを重視しています。

### **10.1 Information Management Plan**

Information Management Planでは、情報成果物をどのように管理するかを定義します。

実務では、次の内容を含めることを推奨します。

| 項目                              | 定義する内容   |
| ------------------------------- | -------- |
| Management Scope                | 管理対象     |
| Information Item Identification | 識別方法     |
| Information Structure           | 情報構造     |
| Naming Convention               | 命名規則     |
| Storage                         | 保存場所     |
| Access Control                  | アクセス権限   |
| Responsibility                  | 作成・管理責任  |
| Review                          | レビュー方法   |
| Approval                        | 承認方法     |
| Version Control                 | バージョン管理  |
| Configuration Management        | 構成管理との関係 |
| Traceability                    | トレーサビリティ |
| Retention                       | 保存期間     |
| Disposal                        | 廃棄方法     |
| Security                        | 情報セキュリティ |
| Delivery                        | 提供・納品方法  |

### **10.2 情報成果物のライフサイクル**

実践的には、次のような状態管理を採用できます。

## **Information Item Lifecycle**

1. **Identified**

   必要な情報成果物として識別
2. **Planned**

   作成計画・責任・期限を定義
3. **Draft**

   作成中
4. **Under Review**

   内容のレビュー中
5. **Approved**

   承認済み
6. **Released / Baseline**

   正式利用・ベースライン化
7. **Revised**

   改訂・変更
8. **Superseded / Retired**

   後継版への置換・廃止

この状態モデルは15289に規定された固定の状態一覧ではなく、運用に向けた推奨モデルです。

特に重要なのは、承認済み成果物と作成中成果物を区別し、過去の承認状態を追跡できるようにすることです。

### **10.3 Configuration Managementとの連携**

情報成果物も構成管理の対象にします。

例えば次の関係です。

```
Project Baseline
  |
  +-- Requirements Baseline
  |
  +-- Architecture Baseline
  |
  +-- Design Baseline
  |
  +-- Test Baseline
  |
  +-- Release Baseline
```

ある要求が変更された場合、関連する設計書、実装、テスト仕様、運用文書への影響を確認できる仕組みが必要です。

## **11. 関連するISO/IEC/IEEE規格との連携**

15289単独で開発標準を構築するよりも、関連規格を役割別に組み合わせる方が効果的です。

ここでは、特に重要な規格を整理します。

### **11.1 中核となるライフサイクル規格**

[ISO/IEC/IEEE 12207:2017 - IEC Standards - VDE Publishing House](https://images.openai.com/static-rsc-4/ppn9uGjeBpYOw1rlwjpSpsuNQlWnQ6Xqpu6DZjfTgoGSoO4LbJ1wGaSaOWXKpe2cj2SJgW91kZnFoWh1nwn_IqW-4Am0_UqHC_TNPUTz1kig48V_FR2OUIMRW5E9K6_3-SUOWIuweXrCsaozYP-VmsmpF5EpHNzEXc8WFCyb3M8?purpose=inline)

**ISO/IEC/IEEE 12207:2026**

ソフトウェアライフサイクルプロセス。

要求、開発、運用、保守、廃棄などのプロセスを定義します。

2026年4月発行・第2版

[ISO公式規格情報](https://www.iso.org/standard/90219.html?utm_source=chatgpt.com)

[ISO/IEC/IEEE 15288:2023 - System Life Cycle Processes Standard Guide](https://images.openai.com/static-rsc-4/Yc5Z0Aq8vSew5Ukf0PVjJqGloF5WCchFmTnHEs_IDGvDvmvg-ADOvaoh7850D-B-67QFqR42v9p9aQZ7xrOc7x0sZmjCHqX6fKEUA-2ucsJKG4SE4Jufo7866LoPhSrG3r4CPpHo8i5K4OwhvKKzYP8WyroIQGj6YXp9Lfsygw8?purpose=inline)

**ISO/IEC/IEEE 15288:2023**

システムライフサイクルプロセス。

システム全体の構想、開発、製造、運用、保守、廃棄を対象とします。

2023年5月発行・第2版

[ISO公式規格情報](https://www.iso.org/standard/81702.html?utm_source=chatgpt.com)

[ISO/IEC/IEEE 15289:2019 - IEC-Normen - VDE VERLAG](https://images.openai.com/static-rsc-4/FpFQp0pPEw02KKgqUYsFghJU_-Ri5VeBE83awV9QPgMu8rPF5rvjPnZZW04LQW5uJSgBniAhL8pXNq7WcCijDOv3vhPnvaGQ4Z-RB0DGAF5O9-atJPURxlyrYofkhATvbhh0SMqhYJu4BFNqqTupZ7NQ5S_rhueT2kf6tPdXrMo?purpose=inline)

**ISO/IEC/IEEE 15289:2019**

ライフサイクル情報成果物の内容。

12207・15288のプロセスを支援する文書・情報成果物の体系を定義します。

[ISO公式規格情報](https://www.iso.org/standard/74909.html?utm_source=chatgpt.com)

特に重要な点があります。

**12207:2026と15288:2023は、15289:2019より新しい世代です。**

15289:2019の基礎となったプロセス規格は旧版なので、今後の運用では新しいプロセス規格との対応関係を別途管理する必要があります。

次期15289の改訂も、この世代間の整合を図る重要な動きです。

[image](https://www.google.com/s2/favicons?domain=https://www.iso.org\&sz=32)

Software life cycle processes+2



### **11.2 要求・設計・品質関連規格**

| 規格                      | 主な役割       | 15289との関係                    |
| ----------------------- | ---------- | ---------------------------- |
| ISO/IEC/IEEE 29148:2018 | 要求エンジニアリング | 要求関連成果物の詳細化                  |
| ISO/IEC/IEEE 42010:2022 | アーキテクチャ記述  | Architecture Descriptionの詳細化 |
| ISO/IEC 25010:2023      | 製品品質モデル    | 品質要求・品質評価の根拠                 |
| ISO/IEC/IEEE 26514:2022 | 利用者向け情報    | User Documentationの詳細化       |

それぞれの特徴を説明します。

**ISO/IEC/IEEE 29148:2018**

要求エンジニアリングに関する規格です。

- 要求の識別
- 要求の獲得
- 要求分析
- 要求仕様
- 要求の検証
- 要求の妥当性確認
- 要求トレーサビリティ

15289のSystem Requirements Specificationなどを、より詳細に設計する際に利用します。

なお、29148も次期DISが開発中です。

[image](https://www.google.com/s2/favicons?domain=https://www.iso.org\&sz=32)

Requirements engineering+1



**ISO/IEC/IEEE 42010:2022**

アーキテクチャ記述の構造と表現に関する規格です。

- Architecture Description
- Stakeholder
- Concern
- Viewpoint
- View
- Model Kind
- Architecture Description Framework

15289のSystem Architecture Descriptionを具体化する際の中心的な規格です。

特に、アーキテクチャそのものと、アーキテクチャを記述した成果物を区別する考え方が重要です。

[image](https://www.google.com/s2/favicons?domain=https://www.iso.org\&sz=32)

Architecture description+1



**ISO/IEC 25010:2023**

製品品質モデルを定義します。

品質要求を定義し、品質評価やテストの観点を明確にする際に利用します。2023年版では9つの品質特性を定義しています。

[image](https://www.google.com/s2/favicons?domain=https://www.iso.org\&sz=32)

Product quality model



**ISO/IEC/IEEE 26514:2022**

利用者向け情報の設計・開発を扱います。

ユーザーマニュアル、オンラインヘルプなどを作成する際に、User Documentationを詳細化するために利用します。

[image](https://www.google.com/s2/favicons?domain=https://www.iso.org\&sz=32)

ISO



### **11.3 文書・コンテンツ管理関連規格**

| 規格                      | 主な役割              |
| ----------------------- | ----------------- |
| ISO/IEC/IEEE 26531:2023 | ライフサイクル情報のコンテンツ管理 |
| ISO 9001:2015           | 品質マネジメントシステム      |
| ISO 15489-1:2016        | 記録管理              |
| ISO/IEC 27001:2022      | 情報セキュリティマネジメント    |
| ISO 10007:2017          | 構成管理のガイドライン       |

特に26531は重要です。

**ISO/IEC/IEEE 26531:2023**

コンテンツ管理に関する規格です。

- コンテンツの収集
- コンテンツの構造化
- コンテンツの再利用
- コンテンツの改訂
- コンテンツの承認
- コンテンツの公開
- コンテンツ管理システム

15289が「どのような情報成果物が必要で、何を含むべきか」を扱うのに対し、26531は「そのコンテンツをどのように管理・再利用・公開するか」を扱います。

特に大規模な開発組織では、両者を組み合わせる価値があります。

[image](https://www.google.com/s2/favicons?domain=https://www.iso.org\&sz=32)

ISO+2



### **11.4 ライフサイクル管理のガイドライン**

さらに、次の規格も重要です。

| 規格                        | 用途                        |
| ------------------------- | ------------------------- |
| ISO/IEC/IEEE 24748-1:2024 | ライフサイクル管理全般               |
| ISO/IEC/IEEE 24748-2:2024 | 15288の適用ガイド               |
| ISO/IEC/IEEE 24748-3      | 12207の適用に関するガイドラインとして確認対象 |

24748シリーズは、ライフサイクル規格を実際の組織・プロジェクトに適用するためのガイドとして有用です。

特に24748-1と24748-2は2024年版が発行されています。

[image](https://www.google.com/s2/favicons?domain=https://www.iso.org\&sz=32)

ISO+1



## **12. 推奨する規格の組み合わせ**

実際の開発標準を構築する場合、以下のような階層構造を推奨します。

## **開発標準の規格体系**

**ライフサイクル管理**

ISO/IEC/IEEE 24748

**システム**

ISO 15288

**ソフトウェア**

ISO 12207

**情報成果物の共通体系**

ISO/IEC/IEEE 15289

**要求**

ISO 29148

**アーキテクチャ**

ISO 42010

**品質**

ISO 25010

**利用者情報**

ISO 26514

**情報管理・コンテンツ管理**

ISO/IEC/IEEE 26531

ISO 15489 / ISO 10007

この体系のポイントは、15289を文書作成の規格として孤立させないことです。

ライフサイクルプロセスから必要な情報成果物を導き出し、専門規格で個々の内容を具体化し、コンテンツ管理・構成管理によって維持する構造にします。

## **13. 実務への適用方法：推奨する導入手順**

ここからは、規格を実際の開発標準として使うための具体的な手順です。

### **Step 1：対象範囲を定義する**

まず、対象とする開発・運用範囲を明確にします。

例：

- 新規システム開発
- ソフトウェア開発
- 既存システムの改修
- 保守開発
- パッケージソフトウェア導入
- システム移行
- 運用・サービス管理

すべての活動を同一の成果物体系で管理する必要はありません。

### **Step 2：ライフサイクルプロセスを定義する**

12207・15288を参考に、対象組織で実施するプロセスを定義します。

ここでは、開発方法論を固定する必要はありません。

ウォーターフォール、アジャイル、反復型、段階的開発などに対応できる構造にします。

### **Step 3：必要なInformation Itemを識別する**

15289の第10章をベースに必要な情報成果物を選定します。

追加で必要な組織固有の成果物も定義します。

### **Step 4：Information Item Catalogを作成する**

組織全体の成果物を一覧管理します。

例えば次のような構造です。

| 属性        | 例                               |
| --------- | ------------------------------- |
| Item ID   | ARCH-001                        |
| Item Name | System Architecture Description |
| Type      | Description                     |
| Purpose   | システムアーキテクチャの記述                  |
| Process   | Architecture Definition         |
| Owner     | System Architect                |
| Reviewer  | Architecture Review Board       |
| Approval  | Project Manager                 |
| Required  | Conditional                     |
| Template  | architecture-description.md     |

### **Step 5：成果物テンプレートを作成する**

各Information Itemについて、テンプレートを作成します。

テンプレートには、以下を含めます。

- 文書の目的
- 適用範囲
- 必須記載事項
- 任意記載事項
- 記載ルール
- 入力情報
- 出力情報
- 関連成果物
- レビュー基準
- 承認条件

### **Step 6：トレーサビリティを構築する**

次の関係を管理します。

```
Standard
   |
   v
Process
   |
   v
Activity / Task
   |
   v
Information Item
   |
   v
Information Element
   |
   v
Evidence / Record
```

さらに、要求・設計・実装・テスト・リリースの間も関連付けます。

### **Step 7：レビュー・承認・構成管理を導入する**

各成果物に対して、作成・レビュー・承認・変更管理のルールを定義します。

特に重要なのは、承認された成果物が変更されたときに、関連成果物への影響を追跡できることです。

### **Step 8：適合性・有効性を評価する**

単に文書が存在するかだけでなく、次を確認します。

- 必要な情報が存在するか。
- 内容は十分か。
- 正確で矛盾がないか。
- 根拠・出典を追跡できるか。
- 利用者が理解できるか。
- 最新状態に維持されているか。
- 関連プロセスの実施を支援しているか。

## **14. 推奨するInformation Item管理データモデル**

大規模な開発標準では、文書ファイルだけを管理する方法では限界があります。

Information Itemを構造化データとして管理し、Markdownなどを表示・配布用の成果物として扱うことを推奨します。

### **14.1 基本エンティティ**

| エンティティ              | 管理対象         |
| ------------------- | ------------ |
| Standard            | 参照規格         |
| Standard Clause     | 規格の章・節       |
| Process             | ライフサイクルプロセス  |
| Activity            | プロセスの活動      |
| Task                | 活動内の作業       |
| Information Item    | 情報成果物の定義     |
| Information Element | 成果物を構成する情報要素 |
| Document            | 文書ファイル・表現形式  |
| Record              | 記録           |
| Template            | テンプレート       |
| Review              | レビュー         |
| Approval            | 承認           |
| Baseline            | ベースライン       |
| Traceability        | 関連付け         |

### **14.2 Information Itemのデータ構造例**

以下は組織独自の管理モデルの例です。

```
information_item:
  id: ARCH-001

  name:
    en: System Architecture Description
    ja: システムアーキテクチャ記述書

  type: DESCRIPTION

  standard_references:
    - standard: ISO/IEC/IEEE 15289:2019
      clause: "10.58"
    - standard: ISO/IEC/IEEE 42010:2022

  purpose: >
    システムのアーキテクチャを
    ステークホルダーに説明する。

  lifecycle:
    creation_phase: ARCHITECTURE
    maintenance: true

  applicability:
    default: CONDITIONAL
    tailoring_allowed: true

  responsibility:
    owner: SYSTEM_ARCHITECT
    reviewer: ARCHITECTURE_REVIEWER
    approver: PROJECT_AUTHORITY

  content:
    - id: ARCH-001-CE-001
      name: Scope
      required: true

    - id: ARCH-001-CE-002
      name: Stakeholders
      required: true

    - id: ARCH-001-CE-003
      name: Concerns
      required: true

    - id: ARCH-001-CE-004
      name: Architecture Views
      required: true

  traceability:
    upstream:
      - REQUIREMENTS
    downstream:
      - DESIGN
      - IMPLEMENTATION
      - TEST
```

これは15289の公式データ形式ではありません。組織でInformation Itemを機械的に管理するための提案です。

### **14.3 管理方式の推奨**

次の構成が効果的です。

**Single Source of Truth**

**YAML / JSON**

Information Item定義・Information Element定義・適用条件

**JSON Schema**

構造・制約検証

**Traceability Graph**

関連性・追跡性

**Markdown / PDF / HTML**

人間が読む情報成果物

**SQLite**

検索・集計・関連分析用の派生インデックス

この構成であれば、文書体系を機械的に検証できるようになり、将来AIエージェントによる文書生成や整合性確認にも対応しやすくなります。

## **15. AI開発・AI Agentとの連携**

今後のソフトウェア開発では、15289をAI開発の基盤として利用することも有効です。

特に、AI Agentに要求分析、設計、実装、テスト、文書作成を担当させる場合、成果物の定義が曖昧だと、生成物の品質や一貫性を維持できません。

### **15.1 AIにInformation Itemを理解させる**

AI Agentに次の情報を与えます。

- Information Itemの識別子
- 作成目的
- 必須情報要素
- 入力となる成果物
- 出力する成果物
- 適用する規格
- 作成ルール
- レビュー基準
- 承認条件
- トレーサビリティ

これにより、AIが単に「設計書を作成する」のではなく、定義された成果物仕様に基づいて作成できます。

### **15.2 AI Agentの役割分担**

| Agent               | 主な役割      | 関連Information Item             |
| ------------------- | --------- | ------------------------------ |
| Requirements Agent  | 要求分析・仕様作成 | Requirements Specification     |
| Architecture Agent  | アーキテクチャ設計 | Architecture Description       |
| Design Agent        | 詳細設計      | Design Description             |
| Development Agent   | 実装        | Implementation関連成果物            |
| Test Agent          | テスト設計・実行  | Test Plan / Procedure / Report |
| Quality Agent       | 品質評価      | Evaluation Report              |
| Documentation Agent | 文書作成      | 各種Information Item             |
| Review Agent        | 成果物レビュー   | Review Records                 |
| Configuration Agent | 構成・変更管理   | CM Plan / Status Report        |

### **15.3 AIによる成果物の品質検証**

AIによって、次のような検証を自動化できます。

1. 必須Information Elementの存在確認
2. 要求と設計の整合性確認
3. 設計と実装の整合性確認
4. 要求とテストのトレーサビリティ確認
5. 文書間の矛盾検出
6. 用語・識別子の統一確認
7. 未承認成果物の検出
8. 古い成果物の検出
9. 根拠のない記述の検出
10. 変更による影響範囲の分析

ただし、AIの検証結果をそのまま承認記録にしてはいけません。

AIによる検証結果、実際の証拠、人間によるレビュー・承認を区別して管理します。

## **16. 実務で避けるべきアンチパターン**

15289を導入する際には、次のような失敗を避ける必要があります。

| アンチパターン            | 問題           | 対策                 |
| ------------------ | ------------ | ------------------ |
| 文書の大量作成            | 文書作成が目的化する   | プロセスとの関連を明確化       |
| 全成果物の強制            | 不必要な文書が増える   | テーラリング             |
| 1文書1ファイルの固定        | 管理が複雑になる     | 論理情報と物理媒体を分離       |
| RecordとDocumentの混同 | 証跡の信頼性が低下    | 記録を独立管理            |
| テンプレートの固定化         | プロジェクトに適合しない | 共通要素と固有要素を分離       |
| 成果物間の関連未管理         | 変更影響が分からない   | Traceability Graph |
| 承認履歴の上書き           | 過去の判断を追跡できない | 承認履歴を保存            |
| 規格の旧版を放置           | 規格との対応が陳腐化   | 規格バージョン管理          |
| AI生成文書の無検証利用       | 誤情報が正式文書に混入  | 根拠・レビュー・承認を必須化     |

### **特に重要な考え方**

15289を導入する目的は、文書の数を増やすことではありません。

**必要な情報を、必要な人に、必要なタイミングで、適切な品質で提供できる仕組みを構築すること**です。

## **17. 導入時の適合性チェックリスト**

以下は、組織・プロジェクトで15289を実践するための推奨チェックリストです。

**導入状況**

# **0/26**

**1. 規格・プロセスの理解**

適用する15289の版を明確にしている

12207・15288との関係を整理している

対象ライフサイクルを定義している

適用範囲と対象者を定義している

**2. Information Item管理**

Information Item Catalogを作成している

各成果物の目的を明確にしている

Generic Typeを識別している

必要なInformation Elementを定義している

成果物の責任者を定義している

成果物のテンプレートを管理している

**3. プロセス・トレーサビリティ**

ProcessとInformation Itemを関連付けている

入力・出力を明確にしている

要求・設計・実装・テストを関連付けている

成果物の作成タイミングを定義している

非適用の理由を記録している

**4. 記録・構成管理**

Recordを独立管理している

レビュー・承認履歴を保存している

成果物のバージョンを管理している

ベースラインを管理している

変更影響分析ができる

保存・廃棄ルールを定義している

**5. 品質・継続改善**

成果物のレビュー基準がある

成果物の品質を評価している

規格の改訂を監視している

プロセス改善を実施している

AI生成成果物の検証ルールがある

チェックをリセット

## **18. 総合評価と推奨方針**

私の評価では、15289はソフトウェア開発標準を体系化するうえで、非常に重要な規格です。

ただし、15289だけで開発標準全体を完成させることはできません。

それぞれの規格の役割を分離し、組み合わせる必要があります。

### **推奨する優先順位**

| 優先度 | 規格                 | 導入目的         |
| --- | ------------------ | ------------ |
| 最優先 | ISO/IEC/IEEE 15289 | 情報成果物の共通体系   |
| 最優先 | ISO/IEC/IEEE 12207 | ソフトウェア開発プロセス |
| 高   | ISO/IEC/IEEE 15288 | システム開発プロセス   |
| 高   | ISO/IEC/IEEE 29148 | 要求管理         |
| 高   | ISO/IEC/IEEE 42010 | アーキテクチャ設計    |
| 高   | ISO/IEC/IEEE 26531 | コンテンツ管理      |
| 中   | ISO/IEC/IEEE 24748 | ライフサイクル適用    |
| 中   | ISO/IEC 25010      | 品質要求・評価      |
| 中   | ISO/IEC/IEEE 26514 | 利用者向け情報      |

### **最終的な推奨アーキテクチャ**

開発標準を構築する場合、以下の5階層に分けることを推奨します。

1. **Process Standard**：開発プロセスを定義する。
2. **Information Item Standard**：必要な情報成果物を定義する。
3. **Information Content Standard**：各成果物に必要な情報要素を定義する。
4. **Document Standard**：文書の構成・記述・表現方法を定義する。
5. **Information Management Standard**：成果物・記録・変更・承認を管理する。

この構造なら、特定の開発言語や開発手法に依存せず、複数のプロジェクト・技術・開発方式に適用できます。

## **19. 調査資料・一次情報**

今回の調査では、ISO公式サイト、IEEE Standards Association、公開されている規格プレビューを優先しました。

特に重要な一次情報をまとめます。

| 資料                                                                                                                                            | 用途               |
| --------------------------------------------------------------------------------------------------------------------------------------------- | ---------------- |
| [ISO/IEC/IEEE 15289:2019](https://www.iso.org/standard/74909.html?utm_source=chatgpt.com)                                                     | 15289の公式規格情報     |
| [ISO/IEC/IEEE DIS 15289](https://www.iso.org/standard/94699.html?utm_source=chatgpt.com)                                                      | 次期規格の開発状況        |
| [15289:2019 規格プレビュー](https://assets.vde-verlag.de/iec-normen/preview-pdf/info_isoiecieee15289%7Bed4.0%7Den.pdf?utm_source=chatgpt.com#page=9) | 章構成・第10章の一覧      |
| [ISO/IEC/IEEE 12207:2026](https://www.iso.org/standard/90219.html?utm_source=chatgpt.com)                                                     | 最新のソフトウェアライフサイクル |
| [ISO/IEC/IEEE 15288:2023](https://www.iso.org/standard/81702.html?utm_source=chatgpt.com)                                                     | 最新のシステムライフサイクル   |
| [ISO/IEC/IEEE 29148:2018](https://www.iso.org/standard/72089.html?utm_source=chatgpt.com)                                                     | 要求エンジニアリング       |
| [ISO/IEC/IEEE 42010:2022](https://www.iso.org/standard/74393.html?utm_source=chatgpt.com)                                                     | アーキテクチャ記述        |
| [ISO/IEC/IEEE 26531:2023](https://www.iso.org/standard/81703.html?utm_source=chatgpt.com)                                                     | コンテンツ管理          |
| [ISO/IEC/IEEE 26514:2022](https://www.iso.org/standard/77451.html?utm_source=chatgpt.com)                                                     | 利用者向け情報          |
| [ISO/IEC 25010:2023](https://www.iso.org/standard/78176.html?utm_source=chatgpt.com)                                                          | 製品品質モデル          |
| [ISO/IEC/IEEE 24748-1:2024](https://www.iso.org/standard/84709.html?utm_source=chatgpt.com)                                                   | ライフサイクル管理ガイド     |
| [ISO/IEC/IEEE 24748-2:2024](https://www.iso.org/standard/84661.html?utm_source=chatgpt.com)                                                   | 15288適用ガイド       |

### **調査上の制約・注意事項**

- ISO規格の正式本文は著作権で保護されています。公開プレビューだけでは、すべての規範的要求事項を確認できません。
- 今回の内容は、公開情報と規格の概要・プレビューに基づく実践的な分析です。認証・契約上の適合性を判断する場合は、正式版の全文確認が必要です。
- 15289:2019の第10章は10.1がGeneral、個別の情報成果物は10.2～10.74です。したがって、個別情報成果物は**73項目**です。前述の一覧に記載した項目数の「74」は誤りです。
- 次期15289の正式発行前に、そのDISの内容を確定規格として扱わないようにしてください。

## **20. このガイドラインの保存・管理方針**

今回の内容は、単なる調査レポートではなく、継続的に参照する開発標準の基礎資料として保存することを推奨します。

推奨ファイル名：

**iso-iec-ieee-15289-practical-guideline.md**

推奨保存先：docs/references/iso-iec-ieee-15289/

&#x20;ファイル名をコピー

将来的には、次のように分割して管理することも推奨します。

```
docs/
└── references/
    └── iso-iec-ieee-15289/
        ├── iso-iec-ieee-15289-overview.md
        ├── iso-iec-ieee-15289-practical-guideline.md
        ├── iso-iec-ieee-15289-information-item-catalog.md
        ├── iso-iec-ieee-15289-generic-types.md
        ├── iso-iec-ieee-15289-process-mapping.md
        ├── iso-iec-ieee-15289-record-management.md
        ├── iso-iec-ieee-15289-tailoring-guideline.md
        ├── iso-iec-ieee-15289-implementation-guideline.md
        └── iso-iec-ieee-15289-references.md
```

**最も重要な推奨事項**

15289を単なる文書テンプレート集として扱わず、12207・15288のプロセスと結び付いたInformation Item管理体系として実装してください。

さらに、29148・42010・26531などを組み合わせ、情報成果物の定義、内容、生成、検証、承認、変更管理まで一貫して管理できる仕組みにすることが理想です。