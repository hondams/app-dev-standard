# ISO/IEC/IEEE 29148 Implementation Guideline
## 要求に基づくソフトウェア実装ガイドライン

- **Document ID**: STD-ISO-IEC-IEEE-29148-IMPL
- **Document Name**: ISO/IEC/IEEE 29148 Implementation Guideline
- **File Name**: `iso-iec-ieee-29148-implementation-guideline.md`
- **Version**: 1.0
- **Status**: Draft
- **Primary Reference**: ISO/IEC/IEEE 29148:2018
- **Related Standards**: ISO/IEC/IEEE 12207, ISO/IEC/IEEE 15288, ISO/IEC/IEEE 15289, ISO/IEC/IEEE 42010, ISO/IEC 25010
- **Document Language**: Japanese

---

# 1. はじめに

## 1.1 目的

本ガイドラインは、ISO/IEC/IEEE 29148の要求工学の考え方に基づき、定義・分析・承認された要求を、ソフトウェアの設計、実装、統合、検証へと確実に展開するための実践的な指針を定める。

要求を単に仕様書に記述するだけでは、要求が実際のソフトウェアに正しく反映されたことを保証できない。

要求は、アーキテクチャ、設計要素、実装要素、テストケース、検証結果へと体系的に展開され、それぞれの関係と実現状況を追跡できる必要がある。

本ガイドラインでは、以下を実現することを目的とする。

1. 要求から設計・実装への一貫した展開
2. 要求と実装対象の明確な対応付け
3. 要求の分解・導出・割当ての適切な管理
4. 機能要求と品質要求の確実な実現
5. アーキテクチャ・設計との整合性維持
6. 実装と要求の双方向トレーサビリティ
7. 実装結果の客観的な検証と証拠管理
8. 要求変更に対する実装影響分析
9. 実装品質と開発プロセスの継続的改善
10. AIを活用した実装作業の統制と再現性確保

## 1.2 基本的な考え方

本ガイドラインでは、実装を単なるプログラミング作業として扱わない。

実装とは、承認された要求と設計上の意思決定に基づき、要求されたシステムの特性、機能、振る舞い、制約を実際の成果物として実現する工学的活動である。

基本的な流れは以下のとおりとする。

```text
Business / Mission Needs
          |
          v
Stakeholder Requirements
          |
          v
System Requirements
          |
          v
Software Requirements
          |
          v
Architecture Definition
          |
          v
Design Definition
          |
          v
Implementation
          |
          v
Integration
          |
          v
Verification
          |
          v
Validation
          |
          v
Release
```

この流れは一方向のウォーターフォールを意味しない。

要求、アーキテクチャ、設計、実装、検証の間では、必要に応じて反復とフィードバックを行う。

ただし、承認済み要求やベースラインを変更する場合には、所定の変更管理を実施する。

## 1.3 ISO/IEC/IEEE 29148との関係

ISO/IEC/IEEE 29148は、要求工学のプロセス、要求の品質、要求関連情報項目、要求管理などを扱う。

本ガイドラインは、同規格の要求工学に関する考え方を、ソフトウェアの設計・実装・統合・検証に適用するための組織独自の実践指針である。

本ガイドライン自体が、ISO/IEC/IEEE 29148の正式な規定や逐条解説を構成するものではない。

また、実装プロセスについてはISO/IEC/IEEE 12207、システムライフサイクルについてはISO/IEC/IEEE 15288との整合性を考慮する。

## 1.4 適用範囲

以下を適用対象とする。

- 業務アプリケーション
- Webアプリケーション
- デスクトップアプリケーション
- モバイルアプリケーション
- Web API・サービス
- バッチ処理・バックグラウンド処理
- データベースシステム
- 分散システム
- マイクロサービス
- クラウドシステム
- 組込みソフトウェア
- 既存システムの改修・保守

特定のプログラミング言語、フレームワーク、開発手法に依存しない。

---

# 2. 基本原則

## 2.1 要求中心の実装

実装は、承認済み要求を実現するために行う。

実装者の独自判断や技術的な好みを、要求の代替として扱ってはならない。

要求に記載されていない実装上の判断が必要な場合は、設計判断、技術的制約、または新たな導出要求として適切に記録する。

## 2.2 要求と実装の分離

要求は「何を実現する必要があるか」を定義する。

設計は「どのような構造・方式で実現するか」を定義する。

実装は「設計を具体的な成果物として実現する」活動である。

原則として、それぞれの責務を混同しない。

```text
Requirement
    |
    | What
    v
Architecture / Design
    |
    | How
    v
Implementation
    |
    | Realization
    v
Verification Evidence
```

## 2.3 双方向トレーサビリティ

実装対象から上位要求まで遡れること、要求から実装対象まで追跡できることを必須とする。

以下を確認できるようにする。

- なぜこのクラスが存在するのか。
- なぜこのAPIが必要なのか。
- なぜこのデータ項目が必要なのか。
- どの要求を実現するための実装なのか。
- どのテストによって要求の充足を確認するのか。

## 2.4 設計整合性

実装は承認済みアーキテクチャと設計に従う。

設計上の判断を変更する必要がある場合は、影響範囲を評価し、必要なレビュー・承認を実施する。

## 2.5 検証可能性

実装の完了は、コードを書き終えたことだけでは判断しない。

要求の実現状況を確認するための検証方法と証拠を明確にする。

## 2.6 変更可能性

要求・設計・実装はライフサイクルを通じて変化する。

変更によって影響を受ける要求、設計、コード、データ、API、テスト、運用情報を追跡できるようにする。

## 2.7 過剰実装の防止

要求に根拠のない機能、複雑性、依存関係を追加しない。

追加が必要な場合は、その必要性と根拠を明確にし、適切な承認を得る。

---

# 3. 要求から実装への展開モデル

## 3.1 全体モデル

要求から実装への展開は、以下の関係を基本とする。

```text
Business Needs
      |
      v
Stakeholder Requirements
      |
      v
System Requirements
      |
      v
Software Requirements
      |
      v
Architecture Elements
      |
      v
Design Elements
      |
      v
Implementation Elements
      |
      v
Verification Cases
      |
      v
Verification Results
```

それぞれの階層は、多対多の関係を許容する。

例えば、1つの要求を複数のコンポーネントで実現することも、複数の要求を1つのコンポーネントで実現することもある。

そのため、単純な親子関係だけでなく、関係の種類を明確にしたトレーサビリティグラフを使用する。

## 3.2 要求と実装の関係

基本的な関係を以下に示す。

| 上位要素 | 下位要素 | 関係 |
|---|---|---|
| Requirement | Architecture Element | ARCHITECTURAL_ALLOCATION |
| Requirement | Design Element | DESIGN_ALLOCATION |
| Requirement | Implementation Element | IMPLEMENTATION_ALLOCATION |
| Requirement | Derived Requirement | DERIVATION |
| Design Element | Implementation Element | REALIZED_BY |
| Implementation Element | Test Case | VERIFIED_BY |
| Requirement | Test Case | REQUIREMENT_VERIFICATION |
| Test Case | Test Result | PRODUCES |
| Test Result | Evidence | SUPPORTED_BY |

これらは実務向けの推奨関係モデルであり、規格の正式な関係名をそのまま定義したものではない。

## 3.3 実装対象の分類

実装対象は、少なくとも以下の種類を識別する。

| 分類 | 実装対象 |
|---|---|
| UI | 画面、画面部品、画面遷移 |
| API | REST API、RPC、外部インターフェース |
| Application | アプリケーションサービス、ユースケース |
| Domain | ドメインモデル、業務ルール |
| Component | ソフトウェアコンポーネント |
| Module | モジュール、パッケージ |
| Class | クラス |
| Method | メソッド、関数 |
| Data | データモデル、エンティティ |
| Database | テーブル、ビュー、インデックス |
| Integration | 外部システム連携 |
| Batch | バッチ処理、ジョブ |
| Security | 認証、認可、監査 |
| Configuration | 設定、環境変数 |
| Infrastructure | ネットワーク、実行環境 |
| Test | テストコード、テストケース |

プロジェクトに必要な分類を追加できる。

---

# 4. 実装プロセス

## 4.1 プロセス概要

実装プロセスを以下の段階に分ける。

| Phase | プロセス | 主な目的 |
|---|---|---|
| IMP-01 | Implementation Planning | 実装計画 |
| IMP-02 | Implementation Readiness | 実装開始条件の確認 |
| IMP-03 | Requirement Allocation | 要求の実装対象への割当て |
| IMP-04 | Design Elaboration | 実装可能な設計への具体化 |
| IMP-05 | Implementation Specification | 実装仕様の確定 |
| IMP-06 | Construction | コード・設定・データ等の作成 |
| IMP-07 | Unit Verification | 単体検証 |
| IMP-08 | Integration | コンポーネント統合 |
| IMP-09 | Integration Verification | 統合検証 |
| IMP-10 | Requirement Verification | 要求充足の検証 |
| IMP-11 | Implementation Review | 実装レビュー |
| IMP-12 | Implementation Completion | 実装完了判定 |

これらは固定的な工程順序ではなく、適用する開発ライフサイクルに応じて反復的に実施する。

## 4.2 IMP-01：実装計画

実装を開始する前に、対象範囲、作業、担当、成果物、検証方法を明確にする。

主な作業：

1. 対象要求の確認
2. 要求ベースラインの確認
3. 関連アーキテクチャの確認
4. 関連設計の確認
5. 実装対象の識別
6. 作業単位の分割
7. 実装順序の決定
8. 依存関係の識別
9. 技術的リスクの識別
10. テスト・検証計画の確認
11. 担当者・責任範囲の定義
12. 実装完了条件の定義

成果物：

- Implementation Plan
- Implementation Scope
- Implementation Work Items
- Dependency List
- Implementation Risk Register

## 4.3 IMP-02：実装開始条件の確認

実装を開始する前に、対象要求と設計が実装可能な状態であることを確認する。

確認事項：

- 要求IDが定義されている。
- 要求の内容が理解可能である。
- 要求の承認状態が確認できる。
- 要求の優先度が定義されている。
- 上位要求との関係が明確である。
- 関連アーキテクチャが確認できる。
- 関連設計が確認できる。
- 実装対象が識別できる。
- インターフェースが明確である。
- データ構造が明確である。
- 受入基準が定義されている。
- 検証方法が定義されている。
- 未解決事項が管理されている。

不明確な事項が実装結果に重大な影響を与える場合は、実装開始を保留する。

ただし、探索的実装や技術検証を目的とする作業は、正式な製品実装と区別して実施できる。

## 4.4 IMP-03：要求の割当て（Allocation）

要求を、実現責任を持つアーキテクチャ要素・設計要素・実装要素に割り当てる。

割当ての例：

```text
REQ-CUST-001
    |
    +-- ARCH-CUST-001
            |
            +-- DESIGN-CUST-001
                    |
                    +-- COMP-CUST-001
                    |
                    +-- API-CUST-001
                    |
                    +-- DATA-CUST-001
```

割当てでは以下を明確にする。

- 対象要求ID
- 割当て先ID
- 割当て関係
- 割当て理由
- 実現責任者
- 対応範囲
- 割当て状態
- 関連設計
- 関連検証方法

1つの要求を複数の要素に割り当てる場合は、各要素の責務を明確にする。

割当てがない要求や、要求との関連がない実装要素を放置しない。

## 4.5 IMP-04：設計の具体化（Design Elaboration）

アーキテクチャや設計を、実装可能な詳細レベルまで具体化する。

主な対象：

- コンポーネント構造
- モジュール構造
- クラス構造
- メソッド構造
- インターフェース
- API
- データモデル
- データベース構造
- 処理フロー
- 状態遷移
- エラー処理
- トランザクション
- セキュリティ
- ログ・監査
- 並行処理
- 外部システム連携

設計では、要求を満たすために必要な構造と振る舞いを定義する。

実装技術を選択する場合は、技術選択の理由と制約を記録する。

設計の具体化によって新たな要求が発生した場合は、導出要求として識別し、必要なレビュー・承認を行う。

## 4.6 IMP-05：実装仕様の確定

実装担当者が一貫した判断で作業できるように、実装仕様を定義する。

主な内容：

- 実装対象
- 対象要求
- 対象設計
- モジュール構成
- インターフェース仕様
- 入力・出力仕様
- 処理条件
- データ仕様
- エラー処理
- ログ仕様
- セキュリティ仕様
- 例外処理
- テスト条件
- コーディング規約
- 依存ライブラリ
- 設定項目

実装仕様は、要求や設計と矛盾してはならない。

## 4.7 IMP-06：実装（Construction）

承認された要求・設計・実装仕様に従い、ソフトウェア成果物を作成する。

対象：

- ソースコード
- データベーススキーマ
- API定義
- UI定義
- 設定ファイル
- ビルド定義
- デプロイ定義
- インフラストラクチャ定義
- テストコード
- ドキュメント

実装時の基本原則：

1. 要求の意図を変更しない。
2. 設計との整合性を維持する。
3. 既存のコーディング規約に従う。
4. 不必要な複雑性を追加しない。
5. 重複実装を避ける。
6. 依存関係を適切に管理する。
7. エラー処理を明示する。
8. セキュリティ要件を実装する。
9. テスト可能性を確保する。
10. 変更履歴を管理する。

## 4.8 IMP-07：単体検証

個々の実装要素が、定義された設計・実装仕様に従っていることを確認する。

主な検証対象：

- メソッド
- 関数
- クラス
- モジュール
- コンポーネント
- データ変換処理
- バリデーション
- エラー処理
- 状態遷移

検証方法：

- Unit Test
- Static Analysis
- Code Review
- Boundary Test
- Negative Test
- Exception Test

単体検証だけで、上位要求の充足を保証したものと判断してはならない。

## 4.9 IMP-08：統合

個別に実装したコンポーネントを統合する。

主な作業：

1. インターフェース整合性の確認
2. データ形式の整合性確認
3. 依存関係の確認
4. 通信・接続の確認
5. トランザクションの確認
6. エラー伝播の確認
7. 認証・認可の連携確認
8. ログ・監査の連携確認
9. 外部システムとの接続確認

## 4.10 IMP-09：統合検証

統合されたシステムが、コンポーネント間の要求・設計上の条件を満たすことを確認する。

代表的な検証：

- Integration Test
- API Test
- Contract Test
- Database Integration Test
- End-to-End Test
- Error Handling Test
- Security Integration Test

## 4.11 IMP-10：要求充足の検証

実装されたシステムが、要求の受入基準を満たすことを確認する。

要求ごとに以下を管理する。

- Requirement ID
- Verification Method
- Verification Case
- Verification Procedure
- Expected Result
- Actual Result
- Verification Evidence
- Verification Status

検証方法は、要求の性質に応じて選択する。

| 方法 | 適用例 |
|---|---|
| Test | 実行結果による確認 |
| Analysis | 数値・モデル・性能分析 |
| Inspection | 成果物の目視・構造確認 |
| Demonstration | 動作・操作の実演 |

検証できない要求が存在する場合は、要求または検証方法を再評価する。

## 4.12 IMP-11：実装レビュー

実装成果物が要求、設計、実装標準に適合しているかをレビューする。

レビュー対象：

- 要求との整合性
- 設計との整合性
- コード品質
- セキュリティ
- 性能
- 保守性
- 可読性
- テスト品質
- トレーサビリティ
- ドキュメント
- 依存ライブラリ

## 4.13 IMP-12：実装完了判定

実装完了は、単なるコード作成の終了ではなく、実装成果物と検証結果が所定の完了条件を満たした状態とする。

完了条件は第16章で定義する。

---

# 5. 要求の分解・導出・割当て

## 5.1 要求分解（Decomposition）

上位要求を、実装可能な下位要求に分解する。

例：

```text
REQ-CUST-001
顧客情報を管理できる。
    |
    +-- REQ-CUST-002
    |   顧客情報を登録できる。
    |
    +-- REQ-CUST-003
    |   顧客情報を検索できる。
    |
    +-- REQ-CUST-004
    |   顧客情報を更新できる。
    |
    +-- REQ-CUST-005
        顧客情報を削除できる。
```

分解時には以下を確認する。

- 上位要求の意図が維持されている。
- 下位要求が具体的である。
- 下位要求に重複がない。
- 下位要求間に矛盾がない。
- 必要な要求が不足していない。
- 下位要求の集合が上位要求を満たす。
- 各下位要求に検証方法が定義できる。

## 5.2 導出要求（Derived Requirements）

上位要求に明示されていないが、要求の実現に必要となる要求を導出要求として識別する。

導出の根拠：

- アーキテクチャ上の必要性
- 技術的制約
- セキュリティ上の必要性
- データ保護上の必要性
- 運用上の必要性
- 外部インターフェース上の必要性
- 法令・規制上の必要性
- 信頼性・可用性上の必要性

導出要求には以下を記録する。

- Requirement ID
- Derived From
- Derivation Rationale
- Assumptions
- Constraints
- Impact Analysis
- Review Status
- Approval Status

導出要求をAIや実装者の判断だけで承認済み要求として扱ってはならない。

## 5.3 割当てと導出の区別

以下を明確に区別する。

**Allocation**

既存要求を実現する責任を、アーキテクチャ要素・設計要素・実装要素に割り当てる。

**Decomposition**

上位要求を、より具体的な下位要求に分解する。

**Derivation**

上位要求や外部制約などを分析し、新たな要求を導出する。

これらは異なる活動であり、同じ関係として管理してはならない。

## 5.4 要求分解の終了条件

要求は、実装対象が明確になり、設計・実装・検証が可能な状態まで具体化する。

ただし、要求を不必要に細分化してはならない。

実装要素への割当てが可能であることと、要求そのものをクラスやメソッドの単位に分割することは別である。

---

# 6. アーキテクチャ・設計との整合性

## 6.1 基本原則

実装は、承認済みアーキテクチャと設計を具体化する活動である。

実装の都合だけでアーキテクチャを変更してはならない。

アーキテクチャや設計の変更が必要な場合は、変更理由と影響を記録する。

## 6.2 アーキテクチャとの対応

以下の関係を維持する。

```text
Requirement
    |
    v
Architecture Decision
    |
    v
Architecture Element
    |
    v
Design Element
    |
    v
Implementation Element
```

各実装要素は、関連する設計要素とアーキテクチャ要素を追跡できるようにする。

## 6.3 設計上の意思決定

技術的な選択や重要な設計判断は、ADR（Architecture Decision Record）などで記録する。

記録項目：

- Decision ID
- Context
- Problem
- Decision
- Alternatives
- Decision Rationale
- Consequences
- Related Requirements
- Related Architecture Elements
- Status
- Approval

## 6.4 設計変更

設計変更が必要な場合は、以下を実施する。

1. 変更理由の記録
2. 関連要求の確認
3. 影響する設計要素の確認
4. 影響する実装要素の確認
5. 影響するテストの確認
6. リスク評価
7. 必要な承認
8. 設計情報の更新
9. 実装と検証の更新

---

# 7. 実装対象別のガイドライン

## 7.1 UI実装

UIは、画面要求、操作要求、業務シナリオ、使用性要求に基づいて実装する。

管理対象：

- Screen
- View
- ViewModel
- Component
- Navigation
- User Interaction
- Validation
- Error Message
- Accessibility

確認事項：

- 対応する要求が明確である。
- 画面遷移が設計されている。
- 操作条件が明確である。
- 入力検証が定義されている。
- エラー表示が定義されている。
- 権限に応じた表示・操作制御が実装されている。
- 使用性要求が検証できる。

## 7.2 API実装

APIは、API要求とインターフェース設計に基づいて実装する。

管理対象：

- API Endpoint
- HTTP Method
- Request
- Response
- Schema
- Authentication
- Authorization
- Error Response
- Version
- Rate Limit

OpenAPIなどを利用し、API仕様と実装の整合性を維持する。

確認事項：

- EndpointとMethodが一致する。
- 入出力スキーマが一致する。
- 必須項目・制約が一致する。
- 認証・認可が実装されている。
- エラー応答が定義されている。
- 後方互換性が確認されている。
- APIテストが存在する。

## 7.3 業務ロジック・ドメイン実装

業務ルールとドメインモデルを明確に分離する。

管理対象：

- Domain Entity
- Value Object
- Domain Service
- Business Rule
- Domain Event
- State Transition
- Validation Rule

業務ルールをUIやデータアクセス層に不必要に分散させない。

各業務ルールは、対応する業務要求・機能要求と関連付ける。

## 7.4 データベース実装

データ要求とデータ設計に基づいて実装する。

管理対象：

- Entity
- Table
- Column
- Primary Key
- Foreign Key
- Index
- Constraint
- View
- Stored Procedure
- Migration
- Data Retention

確認事項：

- データ項目が要求と対応している。
- データ型と制約が明確である。
- 整合性制約が実装されている。
- データの保存期間が守られる。
- 個人情報・機密情報が適切に保護される。
- データ移行が管理されている。
- データベース変更の履歴が管理されている。

## 7.5 外部システム連携

外部システムとの連携は、インターフェース要求と連携設計に基づいて実装する。

確認事項：

- 接続方式
- データ形式
- 認証方式
- タイムアウト
- リトライ
- 冪等性
- エラー処理
- 障害時の復旧
- ログ・監査
- バージョン互換性

## 7.6 バッチ・非同期処理

バッチや非同期処理では、処理条件と実行状態を明確にする。

管理対象：

- Job
- Trigger
- Schedule
- Input
- Output
- Processing State
- Retry Policy
- Failure Handling
- Recovery
- Monitoring

特に、二重実行、途中失敗、再実行、部分成功の扱いを定義する。

## 7.7 セキュリティ実装

セキュリティ要求を、具体的な実装要素に割り当てる。

対象：

- Authentication
- Authorization
- Session Management
- Encryption
- Secret Management
- Audit Logging
- Input Validation
- Output Encoding
- Access Control
- Vulnerability Management

セキュリティ要求は、通常の機能要求とは別に独立した検証対象として管理する。

## 7.8 運用・保守実装

運用要求を、ソフトウェアとインフラストラクチャの実装に反映する。

対象：

- Logging
- Monitoring
- Alerting
- Backup
- Restore
- Health Check
- Configuration
- Deployment
- Rollback
- Maintenance
- Diagnostics

運用要求を設計・実装の対象外として扱ってはならない。

---

# 8. 非機能要求・品質要求の実装

## 8.1 基本方針

非機能要求は、実装後に確認するだけでは不十分である。

アーキテクチャ、設計、実装の各段階で考慮し、品質を実現する。

品質要求は、可能な限り定量的な基準に基づいて管理する。

## 8.2 品質特性別の実装観点

| 品質特性 | 主な実装観点 | 主な検証 |
|---|---|---|
| Performance | アルゴリズム、DB、キャッシュ、並列処理 | Performance Test |
| Reliability | 例外処理、障害回復、冪等性 | Reliability Test |
| Availability | 冗長化、ヘルスチェック、復旧 | Availability Test |
| Security | 認証、認可、暗号化 | Security Test |
| Maintainability | モジュール分割、依存管理、可読性 | Code Review、Static Analysis |
| Usability | UI、操作フロー、アクセシビリティ | Usability Test |
| Compatibility | API、データ形式、環境互換性 | Compatibility Test |
| Portability | 環境依存の分離 | Environment Test |
| Safety | 危険状態の防止、制御 | Safety Verification |

品質特性の分類は、適用する品質モデルやプロジェクト標準と整合させる。

## 8.3 性能要求

性能要求には以下を定義する。

- 測定対象
- 負荷条件
- データ量
- 同時利用者数
- 測定環境
- 測定方法
- 評価基準

実装では、性能要求を満たすための設計判断を記録する。

## 8.4 セキュリティ要求

セキュリティは、設計時から実装、テスト、運用まで継続的に管理する。

脅威分析、セキュアコーディング、依存ライブラリ検査、脆弱性診断を組み合わせる。

## 8.5 保守性要求

保守性は、以下のような実装上の特性によって支える。

- 責務の明確化
- 適切なモジュール分割
- 依存関係の制御
- テスト可能性
- コーディング規約
- ドキュメント
- 変更容易性

## 8.6 品質要求の検証

品質要求ごとに、測定条件と評価基準を明確にする。

「性能が良い」「安全である」「保守しやすい」といった主観的な判断だけで合格としてはならない。

---

# 9. 実装標準・コーディング規約

## 9.1 基本方針

実装は、組織またはプロジェクトで定義された開発標準に従う。

標準には以下を含める。

- 言語別コーディング規約
- 命名規則
- ディレクトリ構成
- アーキテクチャ規約
- モジュール設計規約
- エラー処理規約
- ログ規約
- セキュリティ規約
- テスト規約
- ドキュメント規約
- バージョン管理規約

## 9.2 実装品質

以下を重視する。

- 可読性
- 一貫性
- 単一責任
- 適切な抽象化
- 依存関係の明確化
- 再利用性
- テスト容易性
- 拡張性
- 保守性

## 9.3 技術的負債

技術的負債を認識し、管理する。

記録項目：

- Debt ID
- Description
- Reason
- Impact
- Risk
- Priority
- Remediation Plan
- Related Requirements
- Related Components

技術的負債を隠れた実装変更として放置しない。

---

# 10. 実装トレーサビリティ

## 10.1 基本方針

要求から実装、検証結果までの関係を追跡できるようにする。

要求とコードを直接結び付けるだけでなく、設計、実装タスク、テストを含めた関係を管理する。

## 10.2 トレーサビリティモデル

```text
Business Need
    |
    v
Requirement
    |
    +----> Architecture Element
    |             |
    |             v
    |        Design Element
    |             |
    |             v
    |       Implementation Element
    |             |
    |             v
    |          Test Case
    |             |
    |             v
    |         Test Result
    |             |
    |             v
    |           Evidence
    |
    +----> Derived Requirement
```

## 10.3 トレーサビリティの種類

| 種類 | 目的 |
|---|---|
| Forward Traceability | 上位要求から下位成果物への追跡 |
| Backward Traceability | 実装から上位要求への追跡 |
| Horizontal Traceability | 同一階層の要素間の追跡 |
| Verification Traceability | 要求と検証の追跡 |
| Change Traceability | 変更と影響対象の追跡 |

## 10.4 実装との対応付け

実装要素には、可能な範囲で以下を関連付ける。

- Implementation ID
- Requirement IDs
- Design Element IDs
- Component ID
- Source File
- Symbol
- Version
- Commit
- Build
- Test Case IDs

コード内のコメントやアノテーションによる要求IDの記述は補助的な手段とする。

正式なトレーサビリティは、構造化された情報として管理する。

## 10.5 トレーサビリティ検査

以下を定期的に確認する。

1. 実装先がない要求
2. 要求との関連がない実装要素
3. テストとの関連がない要求
4. 設計との関連がない実装要素
5. 未検証の要求
6. 孤立した導出要求
7. 廃止された要求を参照する実装
8. 変更後に更新されていない関連成果物

---

# 11. 実装検証と品質保証

## 11.1 VerificationとValidationの区別

**Verification**

実装成果物が、定義された要求・設計・仕様に適合しているかを確認する。

「正しく構築されているか」を確認する活動である。

**Validation**

実装されたシステムが、ステークホルダーの意図や本来のニーズを満たしているかを確認する。

「正しいものを構築しているか」を確認する活動である。

両者を混同してはならない。

## 11.2 検証レベル

| レベル | 検証対象 |
|---|---|
| Unit | 関数・メソッド・クラス |
| Component | コンポーネント |
| Integration | コンポーネント間連携 |
| System | システム全体 |
| Acceptance | 利用者・発注者の受入条件 |

## 11.3 検証成果物

管理対象：

- Verification Plan
- Verification Specification
- Test Case
- Test Procedure
- Test Data
- Test Result
- Defect Report
- Verification Evidence
- Verification Report

## 11.4 不適合管理

検証に失敗した場合は、不適合として管理する。

原因を分類する。

- Requirement Defect
- Design Defect
- Implementation Defect
- Integration Defect
- Test Defect
- Environment Defect
- Configuration Defect

原因を分析したうえで、修正・再検証を実施する。

## 11.5 証拠管理

検証結果には、客観的な証拠を関連付ける。

例：

- テストログ
- テストレポート
- スクリーンショット
- 性能測定結果
- 静的解析結果
- セキュリティ診断結果
- ビルド結果
- コードレビュー記録

証拠には、対象バージョンと実行環境を記録する。

---

# 12. 実装変更管理

## 12.1 基本方針

要求・設計・実装の変更は、構成管理と変更管理の対象とする。

実装者の判断だけで、承認済み要求や設計の意味を変更してはならない。

## 12.2 変更管理プロセス

```text
Change Request
      |
      v
Change Analysis
      |
      v
Impact Analysis
      |
      v
Review / Approval
      |
      v
Implementation Plan Update
      |
      v
Implementation
      |
      v
Verification
      |
      v
Re-baseline
```

## 12.3 影響分析

変更時には、以下を確認する。

| 対象 | 影響分析 |
|---|---|
| Business Needs | 事業目的への影響 |
| Requirements | 要求内容への影響 |
| Architecture | 構造・技術への影響 |
| Design | 設計要素への影響 |
| UI | 画面・操作への影響 |
| API | インターフェースへの影響 |
| Data | データ構造への影響 |
| Code | ソースコードへの影響 |
| Tests | テストへの影響 |
| Security | セキュリティへの影響 |
| Operations | 運用への影響 |
| Deployment | 配備への影響 |

## 12.4 変更履歴

以下を記録する。

- Change ID
- Change Description
- Reason
- Related Requirements
- Related Design Elements
- Related Implementation Elements
- Impact Analysis
- Approval
- Implementation Status
- Verification Result
- Applied Version

## 12.5 後方互換性

API、データ形式、外部インターフェースなどの変更では、既存利用者・既存データへの影響を評価する。

必要に応じて移行計画、互換性維持策、廃止計画を定義する。

---

# 13. 構成管理・バージョン管理

## 13.1 管理対象

以下を構成管理対象とする。

- Requirements
- Architecture
- Design
- Implementation Specifications
- Source Code
- Database Definitions
- API Definitions
- Configuration
- Test Specifications
- Test Results
- Build Definitions
- Deployment Definitions
- Verification Evidence

## 13.2 ベースライン

以下のベースラインを管理することを推奨する。

- Requirements Baseline
- Architecture Baseline
- Design Baseline
- Implementation Baseline
- Verification Baseline
- Release Baseline

各ベースラインには、対象バージョンと承認情報を記録する。

## 13.3 Git管理

ソースコード、設計資料、仕様、テスト資材など、適切な成果物をGitで管理する。

コミットやタグと要求・タスク・変更管理情報を関連付ける。

## 13.4 再現性

実装・ビルド・検証を再現できるように、以下を管理する。

- Source Version
- Dependency Version
- Tool Version
- Compiler Version
- Runtime Version
- Build Configuration
- Environment Configuration
- Test Configuration

---

# 14. CI/CDと自動検証

## 14.1 基本方針

CI/CDを利用して、実装品質と要求充足に関する検査を自動化する。

自動化は、人間によるレビューや承認を置き換えるものではなく、品質保証を支援するものとする。

## 14.2 CIパイプライン

推奨構成：

```text
Source Change
      |
      v
Requirement / Task Traceability Check
      |
      v
Schema Validation
      |
      v
Dependency Validation
      |
      v
Build
      |
      v
Static Analysis
      |
      v
Unit Test
      |
      v
Integration Test
      |
      v
Security Scan
      |
      v
Quality Gate
      |
      v
Artifact Generation
      |
      v
Review / Approval
      |
      v
Release
```

プロジェクトのリスクと規模に応じて構成を調整する。

## 14.3 自動化する検査

| 検査 | 内容 |
|---|---|
| Schema Validation | YAML・JSON等の構造検証 |
| Traceability Validation | 要求・設計・実装・テストの関係検査 |
| Build Validation | ビルド成功確認 |
| Static Analysis | ソースコード解析 |
| Unit Test | 単体テスト |
| Integration Test | 統合テスト |
| Dependency Scan | 依存関係検査 |
| Security Scan | 脆弱性検査 |
| Coverage Analysis | テストカバレッジ分析 |
| Quality Gate | 品質基準の合否判定 |

## 14.4 品質ゲート

以下のような条件を品質ゲートとして設定する。

- ビルドエラーがない。
- 必須テストが成功している。
- 重大なセキュリティ問題が残っていない。
- 必須のトレーサビリティが維持されている。
- コードレビューが完了している。
- 未承認の仕様変更がない。
- 必須成果物が揃っている。

数値基準はプロジェクトの品質計画で定義する。

---

# 15. AIを活用した実装

## 15.1 基本方針

AIエージェントは、要求に基づく設計・実装・テスト・レビューを支援するために利用できる。

ただし、AIが生成した成果物を自動的に正しいものと判断してはならない。

AIの生成物は、検証・レビュー・承認の対象とする。

## 15.2 AIの適用領域

| 活動 | AIの役割 |
|---|---|
| Requirement Analysis | 要求の分析・不足検出 |
| Design | 設計候補の作成 |
| Allocation | 実装対象候補の抽出 |
| Implementation Planning | タスクの分割 |
| Coding | ソースコード生成 |
| Refactoring | コード改善 |
| Test Generation | テストケース生成 |
| Test Analysis | テスト結果分析 |
| Traceability | 関連付け候補の抽出 |
| Impact Analysis | 変更影響の分析 |
| Code Review | コードレビュー支援 |
| Documentation | ドキュメント生成 |

## 15.3 AI実装の基本フロー

```text
Approved Requirements
        |
        v
AI Requirement Analysis
        |
        v
Design / Implementation Planning
        |
        v
Human Review / Approval
        |
        v
AI Implementation
        |
        v
Automated Validation
        |
        v
Human Review
        |
        v
Integration
        |
        v
Verification
        |
        v
Approval / Release
```

## 15.4 AIに与える入力情報

AIによる実装では、最低限以下を入力として与える。

- 対象要求
- 関連要求
- 要求の承認状態
- アーキテクチャ
- 設計
- 実装規約
- コーディング規約
- 関連ソースコード
- 関連テスト
- 対象タスク
- 制約条件
- 完了条件

不明な情報がある場合は、推測と事実を区別する。

## 15.5 AI生成物の管理

AIが生成した成果物には、可能な範囲で以下を記録する。

- Agent ID
- Agent Version
- Prompt Version
- Model Version
- Rule Version
- Schema Version
- Input Artifact Version
- Source Version
- Execution ID
- Generated Artifact
- Validation Result
- Review Status
- Approval Status

## 15.6 AIの禁止事項

以下を禁止または制限する。

1. 未承認要求を確定要求として扱うこと。
2. 根拠のない要求を追加すること。
3. 要求の意図を独自に変更すること。
4. 設計標準を無断で変更すること。
5. 不要な技術・ライブラリを導入すること。
6. テストを実行せず成功と判断すること。
7. 検証結果を捏造すること。
8. トレーサビリティ情報を省略すること。
9. 重大な設計変更を無断で実施すること。
10. セキュリティ制約を無視すること。

## 15.7 人間の承認

重要な意思決定は人間が承認する。

特に以下を承認対象とする。

- 要求の追加・変更
- 重要なアーキテクチャ変更
- セキュリティ設計変更
- データモデルの重大な変更
- 外部インターフェースの変更
- 品質基準の変更
- リリース判定

---

# 16. 実装完了条件（Definition of Done）

## 16.1 基本方針

実装作業の完了と、要求充足の確認を区別する。

実装タスクが完了していても、上位要求の検証が未完了であれば、要求が充足されたとは判断しない。

## 16.2 実装タスクの完了条件

以下を確認する。

- [ ] 対象要求が明確である。
- [ ] 対応する設計が確認されている。
- [ ] 実装対象が明確である。
- [ ] コーディング規約に適合している。
- [ ] 実装レビューが完了している。
- [ ] 必要な単体テストが作成されている。
- [ ] 必須テストが成功している。
- [ ] 静的解析で許容できない問題がない。
- [ ] 必要なトレーサビリティが登録されている。
- [ ] 必要なドキュメントが更新されている。
- [ ] 変更履歴が管理されている。

## 16.3 要求充足の完了条件

以下を確認する。

- [ ] 要求が承認済みである。
- [ ] 要求に対応する設計が存在する。
- [ ] 要求に対応する実装が存在する。
- [ ] 検証方法が定義されている。
- [ ] 検証が実施されている。
- [ ] 受入基準を満たしている。
- [ ] 検証証拠が保存されている。
- [ ] 未解決の重大な不適合がない。
- [ ] 上位要求との整合性が確認されている。
- [ ] 関連する要求・設計・テストが更新されている。

## 16.4 完了状態の区別

以下の状態を区別して管理する。

| 状態 | 意味 |
|---|---|
| NOT_STARTED | 未着手 |
| IN_PROGRESS | 実装中 |
| IMPLEMENTED | 実装完了 |
| UNIT_VERIFIED | 単体検証完了 |
| INTEGRATED | 統合完了 |
| VERIFIED | 要求検証完了 |
| ACCEPTED | 受入確認完了 |
| CLOSED | 対象作業の終了 |

これらは実務向けの推奨状態モデルである。

タスク状態、実行状態、レビュー状態、承認状態、検証状態は、必要に応じて別々の属性として管理する。

---

# 17. 成果物（Information Items）

## 17.1 成果物一覧

| ID | 成果物 | 内容 |
|---|---|---|
| IMP-ART-001 | Implementation Plan | 実装計画 |
| IMP-ART-002 | Implementation Scope | 実装対象範囲 |
| IMP-ART-003 | Requirement Allocation | 要求割当て情報 |
| IMP-ART-004 | Derived Requirements | 導出要求 |
| IMP-ART-005 | Implementation Specification | 実装仕様 |
| IMP-ART-006 | Design Description | 詳細設計 |
| IMP-ART-007 | Source Code | ソースコード |
| IMP-ART-008 | Database Definition | データベース定義 |
| IMP-ART-009 | API Definition | API定義 |
| IMP-ART-010 | Configuration Definition | 設定定義 |
| IMP-ART-011 | Test Specification | テスト仕様 |
| IMP-ART-012 | Test Results | テスト結果 |
| IMP-ART-013 | Verification Evidence | 検証証拠 |
| IMP-ART-014 | Implementation Review | 実装レビュー記録 |
| IMP-ART-015 | Traceability Information | トレーサビリティ情報 |
| IMP-ART-016 | Change Records | 変更記録 |
| IMP-ART-017 | Build Artifacts | ビルド成果物 |
| IMP-ART-018 | Release Artifacts | リリース成果物 |
| IMP-ART-019 | Implementation Report | 実装報告書 |

## 17.2 成果物管理

すべての成果物に同じ管理方法を強制する必要はない。

成果物の特性に応じて、以下を使い分ける。

- YAML / JSON：構造化された情報
- Markdown：人間が読む仕様・説明
- ソースコード：実装
- OpenAPI：API定義
- SQL：データベース定義
- テストコード：自動検証
- XML等：ツール固有の成果物
- Git：変更履歴・バージョン管理

## 17.3 SSOT

要求、設計、タスク、トレーサビリティなどの管理情報は、構造化された情報をSingle Source of Truthとして扱うことを推奨する。

Markdownは、人間が理解しやすい説明・仕様・報告のために使用する。

SQLiteなどのデータベースを検索・分析用の派生インデックスとして利用する場合は、元データとの整合性を維持する。

---

# 18. 実装プロセスの品質評価

## 18.1 基本方針

実装プロセス自体の品質を継続的に評価する。

単にコード量や作業完了件数だけで判断しない。

## 18.2 推奨メトリクス

| 指標 | 目的 |
|---|---|
| Requirement Implementation Coverage | 要求の実装対応率 |
| Requirement Verification Coverage | 要求の検証対応率 |
| Forward Traceability Coverage | 上位から下位への追跡率 |
| Backward Traceability Coverage | 下位から上位への追跡率 |
| Test Pass Rate | テスト成功率 |
| Defect Density | 不具合密度 |
| Rework Rate | 手戻り率 |
| Change Impact Accuracy | 変更影響分析の精度 |
| Build Success Rate | ビルド成功率 |
| Static Analysis Findings | 静的解析指摘 |
| Security Findings | セキュリティ指摘 |
| Review Findings | レビュー指摘 |

## 18.3 メトリクスの注意点

指標を達成すること自体を目的にしてはならない。

例えば、要求実装率が100%であっても、要求の解釈が誤っていれば品質は保証されない。

定量指標と定性的レビューを組み合わせて評価する。

---

# 19. 導入・運用ガイドライン

## 19.1 導入方針

すべてのプロジェクトに、最初からすべての管理項目を適用する必要はない。

プロジェクトの規模、リスク、複雑性、品質要求に応じて適用範囲を調整する。

ただし、要求と実装の関係、変更管理、検証の基本原則は維持する。

## 19.2 段階的導入

### Level 1：基本的な要求対応

- 要求IDの管理
- 要求と実装タスクの関連付け
- 基本的なコードレビュー
- 単体テスト
- Gitによる変更管理

### Level 2：設計・実装トレーサビリティ

- アーキテクチャと要求の関連付け
- 設計要素と実装要素の関連付け
- テストとの関連付け
- 変更影響分析
- 統合テスト

### Level 3：体系的な品質保証

- 要求品質の自動検査
- トレーサビリティの自動検査
- CI/CDによる品質ゲート
- 検証証拠の管理
- 品質メトリクス

### Level 4：高度な自動化・AI活用

- AIによる実装計画生成
- AIによる実装支援
- AIによるテスト生成
- 自動影響分析
- ソースコードと要求の関連分析
- 自動品質評価
- Human-in-the-loopによる承認

## 19.3 適用テーラリング

プロジェクトごとに以下を定義する。

- 適用するプロセス
- 必須成果物
- 必須レビュー
- 必須検証
- トレーサビリティの範囲
- 自動化の範囲
- 承認権限
- 例外管理

テーラリングの理由と承認を記録する。

---

# 20. 関連規格・標準との関係

本ガイドラインは、以下の規格・標準と組み合わせて使用することを推奨する。

| 規格・標準 | 主な役割 | 本ガイドラインとの関係 |
|---|---|---|
| ISO/IEC/IEEE 29148 | 要求工学 | 要求の定義・分析・品質・管理 |
| ISO/IEC/IEEE 12207 | ソフトウェアライフサイクル | ソフトウェアの実装・統合・検証・保守 |
| ISO/IEC/IEEE 15288 | システムライフサイクル | システムレベルの実装・統合・検証 |
| ISO/IEC/IEEE 15289 | ライフサイクル情報項目 | 成果物の内容・構成 |
| ISO/IEC/IEEE 42010 | アーキテクチャ記述 | アーキテクチャと設計の管理 |
| ISO/IEC 25010 | 製品品質モデル | 品質要求と品質評価 |
| ISO/IEC/IEEE 1012 | 検証・妥当性確認 | V&V活動 |
| ISO/IEC/IEEE 1016 | ソフトウェア設計記述 | 設計情報 |
| ISO/IEC/IEEE 828 | 構成管理 | 成果物・ベースライン管理 |
| ISO/IEC 27001 | 情報セキュリティ管理 | セキュリティ管理 |
| ISO/IEC 27002 | 情報セキュリティ管理策 | セキュリティ実装上の管理策 |
| ISO/IEC 5055 | ソースコード品質 | 自動化されたコード品質評価 |
| ISO/IEC/IEEE 29119 | ソフトウェアテスト | テストプロセス・テスト成果物 |

適用する規格の版数、発行状況、正式な適用範囲は、採用時に確認する。

各規格の要求事項を、本ガイドラインだけで完全に代替できるものではない。

---

# 21. 実務上の推奨事項

本ガイドラインを実際の開発標準に採用する場合、特に以下を重視する。

## 21.1 要求を実装可能な状態にする

実装を開始する前に、要求の内容、受入基準、検証方法、関連設計を確認する。

不明確な要求を、実装者の推測だけで補完しない。

## 21.2 要求・設計・実装・テストを一体管理する

要求とソースコードだけを関連付けるのではなく、設計、実装タスク、テスト、検証証拠まで一貫して管理する。

## 21.3 実装対象を明確にする

要求をコンポーネント、API、UI、データ、処理などの実装対象に割り当てる。

要求と実装の対応関係が曖昧なまま開発を進めない。

## 21.4 非機能要求を実装対象にする

性能、セキュリティ、信頼性、保守性などを、実装と検証の対象として扱う。

## 21.5 検証証拠を残す

実装したという事実だけでなく、要求を満たしていることを確認した証拠を管理する。

## 21.6 変更の影響を追跡する

要求変更が発生した場合、設計、実装、テスト、運用に与える影響を確認する。

## 21.7 AIを統制された実装手段として利用する

AIに実装を任せる場合も、要求・設計・規約・検証条件を明示し、成果物の品質と承認を人間が管理する。

---

# 22. まとめ

ISO/IEC/IEEE 29148に基づく要求工学を実際のソフトウェア開発に活用するには、要求を定義するだけでなく、要求を実装可能な設計へ展開し、実際の成果物として実現し、その充足を検証する仕組みが必要である。

本ガイドラインでは、以下の考え方を基本とする。

1. 要求を実装の出発点とする。
2. 要求をアーキテクチャ・設計・実装へ適切に割り当てる。
3. 要求の分解・導出・割当てを区別する。
4. 実装は承認された要求と設計に基づいて行う。
5. 機能要求と品質要求の双方を実現する。
6. 要求・設計・実装・テストを双方向に追跡する。
7. 実装完了と要求充足を区別する。
8. 検証結果と証拠を管理する。
9. 変更管理と構成管理を継続的に実施する。
10. 自動化とAIを活用しながら、人間による判断・承認を維持する。

最終的に目指すのは、個々のソースコードが正しく書かれているだけでなく、システム全体が承認された要求を満たしていることを、根拠と証拠をもって説明できる開発体制である。

---

# Appendix A. 推奨トレーサビリティ構造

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
Software Requirement
    |
    +--------------------------+
    |                          |
    v                          v
Architecture Element      Derived Requirement
    |                          |
    v                          v
Design Element            Design Element
    |                          |
    +------------+-------------+
                 |
                 v
         Implementation Task
                 |
                 v
        Implementation Element
                 |
                 v
             Test Case
                 |
                 v
            Test Result
                 |
                 v
              Evidence
```

# Appendix B. 推奨実装管理情報

実装管理のための情報モデルとして、以下を推奨する。

| Information Element | 主な属性 |
|---|---|
| Implementation | ID、名称、対象、状態 |
| Implementation Plan | ID、対象範囲、期間、担当 |
| Implementation Task | ID、作業内容、担当、状態 |
| Requirement Allocation | 要求ID、割当て先ID、関係 |
| Design Element | ID、設計内容、設計種別 |
| Implementation Element | ID、実装種別、ソース位置 |
| Derived Requirement | ID、導出元、根拠、承認 |
| Verification Case | ID、対象要求、検証方法 |
| Verification Result | ID、実行結果、判定 |
| Evidence | ID、証拠種別、格納先 |
| Change Request | ID、変更理由、影響範囲 |
| Implementation Review | ID、レビュー結果、指摘事項 |

これらのInformation Elementは、プロジェクトの情報モデルに合わせて統合・分割できる。

# Appendix C. 実装時のチェックリスト

## C.1 実装開始前

- [ ] 対象要求を確認した。
- [ ] 要求の承認状態を確認した。
- [ ] 上位要求との関係を確認した。
- [ ] 関連アーキテクチャを確認した。
- [ ] 関連設計を確認した。
- [ ] 実装対象を特定した。
- [ ] インターフェースを確認した。
- [ ] データ仕様を確認した。
- [ ] 検証条件を確認した。
- [ ] 未解決事項を識別した。

## C.2 実装中

- [ ] 要求に従って実装している。
- [ ] 設計との整合性を維持している。
- [ ] コーディング規約に従っている。
- [ ] セキュリティ要求を実装している。
- [ ] エラー処理を実装している。
- [ ] 必要なテストを作成している。
- [ ] 実装変更を記録している。
- [ ] 新たな要求の必要性を識別している。

## C.3 実装完了時

- [ ] ビルドが成功している。
- [ ] 必須テストが成功している。
- [ ] 静的解析が完了している。
- [ ] コードレビューが完了している。
- [ ] トレーサビリティが登録されている。
- [ ] ドキュメントが更新されている。
- [ ] 検証証拠が保存されている。
- [ ] 未解決事項が管理されている。
- [ ] 変更履歴が保存されている。
- [ ] 完了条件を満たしている。

---

# Appendix D. 参考資料

## D.1 主要規格

- ISO/IEC/IEEE 29148:2018 — Systems and software engineering — Life cycle processes — Requirements engineering
- ISO/IEC/IEEE 12207 — Software life cycle processes
- ISO/IEC/IEEE 15288 — System life cycle processes
- ISO/IEC/IEEE 15289 — Content of life-cycle information items
- ISO/IEC/IEEE 42010 — Architecture description
- ISO/IEC 25010 — Product quality model
- ISO/IEC/IEEE 1012 — System, software and hardware verification and validation
- ISO/IEC/IEEE 1016 — Software design descriptions
- ISO/IEC/IEEE 828 — Configuration management

## D.2 関連ガイドライン

- NASA Systems Engineering Handbook
- NASA Software Engineering Handbook
- INCOSE Systems Engineering Handbook
- INCOSE Guide for Writing Requirements
- Software Requirements Engineering practices
- Requirements Traceability practices
- Secure Software Development practices

## D.3 参照URL

- ISO/IEC/IEEE 29148:2018  
  https://www.iso.org/standard/72089.html

- IEC Webstore — ISO/IEC/IEEE 29148  
  https://webstore.iec.ch/en/publication/64315

- IEEE Standards Association — 29148-2018  
  https://standards.ieee.org/ieee/29148/6937/

- ISO/IEC/IEEE 15288:2023  
  https://www.iso.org/standard/81702.html

- NASA Systems Engineering Handbook  
  https://www.nasa.gov/reference/4-0-system-design-processes/

- NASA Software Engineering Handbook  
  https://swehb.nasa.gov/

- INCOSE  
  https://www.incose.org/

---
