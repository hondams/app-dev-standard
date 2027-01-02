# ISO/IEC AWI 26044 / IEEE P26044 実践ガイドライン

**Software and Systems Engineering — Reference Model on Capabilities of Generative AI Tools for Software Engineering**

- 調査基準日: 2027-01-01
- 文書種別: 実践ガイドライン
- 対象: ISO/IEC AWI 26044 / IEEE P26044
- 状態: 規格策定中
- 位置付け: 公式公開情報と実務上の推奨事項を区別した解説資料

---

# 1. 目的と基本的な位置付け

ISO/IEC AWI 26044 / IEEE P26044は、生成AI（Generative AI）ツールの能力をソフトウェアエンジニアリングのプロセスに対応付けるための参照モデルを策定する国際標準化プロジェクトである。

その目的は、生成AIを単なるコード生成ツールとして利用するのではなく、要求分析、アーキテクチャ設計、実装、検証、統合、保守など、ソフトウェア開発全体に体系的に統合することにある。

本ガイドラインでは、以下を扱う。

- 規格の目的と適用範囲
- 4つの主要プロセス領域
- プロセス記述構造
- 関連国際規格
- AI能力分類
- AI Software Factoryへの適用
- AIエージェントの管理
- AIガバナンス
- リスク管理
- 品質評価
- トレーサビリティ
- 導入・成熟度評価

## 1.1 規格の基本情報

| 項目 | 内容 |
|---|---|
| ISO番号 | ISO/IEC AWI 26044 |
| IEEE番号 | IEEE P26044 |
| 英文名称 | Software and Systems Engineering — Reference Model on Capabilities of Generative AI Tools for Software Engineering |
| 日本語参考訳 | ソフトウェア及びシステムズエンジニアリング — ソフトウェアエンジニアリングのための生成AIツール能力に関する参照モデル |
| ISO担当 | ISO/IEC JTC 1/SC 7 |
| IEEE担当 | IEEE Computer Society |
| ISO状態 | Under Development |
| ISO段階 | 20.00 Preparatory |
| 初版 | Edition 1 |

AWIはApproved Work Item、P26044はIEEEの標準化プロジェクト番号である。

両者は同じ標準化テーマに対応するが、それぞれISOとIEEEの識別子である。

## 1.2 標準化の進捗

2027年1月1日時点で確認した情報：

- 2026-05-14: IEEE P26044のPAR承認。
- 2026-09-14: ISO新規プロジェクト承認。
- 2026-09-14: ISO TC/SC作業計画に登録。
- ISO段階: 20.00 Preparatory。

ISOの公開情報には作業草案の準備に関する記述があるが、完成した国際規格として扱ってはならない。

正式な適合性判断は、公開される規格本文に基づいて実施する。

公式情報：

- https://www.iso.org/standard/92419.html
- https://standards.ieee.org/ieee/26044/12571/

---

# 2. 規格の目的と適用範囲

本規格の中心的な対象は、生成AIモデルそのものではなく、ソフトウェアエンジニアリングで利用する生成AIツールの能力と、それらを活用するプロセスである。

## 2.1 対象

- 生成AIツールの能力
- AIツールを利用するプロセス
- ソフトウェア開発工程へのAI統合
- AI利用プロジェクトの管理
- 組織的なAI活用能力
- AI利用のガバナンス
- ISO/IEC/IEEE 12207との関係
- ISO/IEC/IEEE 15288との関係

## 2.2 対象外

- AIシステム自体の要求事項
- AIモデルの学習・訓練
- AIモデルの開発・デプロイメントプロセス
- AIシステム自体のライフサイクルプロセス
- 特定のAI製品や技術の指定

これらは必要に応じてISO/IEC 42001、ISO/IEC 5338などの関連規格を利用する。

## 2.3 想定利用者

1. AIツールベンダー
2. AIを導入する組織
3. ソフトウェア開発チーム
4. プロセスエンジニア
5. 独立評価者

---

# 3. 4つの主要プロセス領域

公式概要では、生成AIツールの能力を以下の4領域に整理している。

## 3.1 Project Processes

生成AIを利用するソフトウェア開発プロジェクトの計画、準備、導入、管理を扱う。

主な管理対象：

- AI導入目的
- AI適用範囲
- AIツール要求
- AIツール選定
- プロジェクト計画
- 開発環境整備
- 既存プロセスとの統合
- リスク管理
- 効果測定
- 変更管理

実務原則：

AIツールを先に選ぶのではなく、既存プロセスの課題を把握し、必要なAI能力を定義してからツールを選定する。

## 3.2 Technical Processes

ソフトウェアエンジニアリングの技術作業を生成AIで支援する。

公式概要で明示されている6領域：

### Requirements Engineering

- 要求事項の抽出
- 要求分析
- 曖昧さ・矛盾の検出
- 要求のトレーサビリティ
- 要求仕様書の作成支援

### Architecture and Design

- アーキテクチャ案の生成
- 設計パターンの提案
- コンポーネント設計
- インターフェース設計
- 設計レビュー

### Implementation

- コード生成
- コード補完
- リファクタリング
- コード説明
- コードレビュー

### Verification and Validation

- テストケース生成
- テストコード生成
- 静的解析支援
- 不具合分析
- 要求とテストの対応付け
- テスト結果分析

### System Integration

- コンポーネント統合支援
- API連携分析
- インターフェース不整合の検出
- 統合テスト支援

### Maintenance

- 既存コードの理解
- 影響分析
- 不具合修正支援
- 技術的負債分析
- リバースエンジニアリング
- ドキュメント更新

## 3.3 Organizational Processes

組織全体で生成AIを活用するための能力・環境・管理体制を整備する。

公式概要で示されている領域：

| 領域 | 管理対象 |
|---|---|
| Quality Assurance | 品質保証 |
| Human Resource Management | 人材・教育・スキル |
| Infrastructure Management | AI利用環境・開発基盤 |
| Process Management | 開発プロセス・標準 |
| Knowledge Management | 知識・ルール・ナレッジ |

## 3.4 Governance Processes

生成AIの利用を適切に統制する。

実務上の主な管理対象：

- AI利用方針
- 責任・権限
- 利用承認
- リスク管理
- 情報セキュリティ
- プライバシー
- 透明性
- 人間による監督
- 監査可能性
- 変更統制

特に、AIが実行できる作業と、人間が判断・承認する作業を明確に区別する。

---

# 4. プロセス記述構造

AWI 26044の公式概要では、ISO/IEC/IEEE 12207とISO/IEC/IEEE 15288に調和したプロセス記述方式を採用している。

基本属性：

| 属性 | 内容 |
|---|---|
| Title | プロセス名 |
| Purpose | 目的 |
| Inputs | 入力 |
| Tasks | タスク |
| Methods | 方法 |
| Tool Capabilities | ツール能力 |
| Outcomes | 成果 |

実務では、次の構造を利用できる。

```yaml
process:
  id: AI-TECH-IMPL
  name: AI-Assisted Implementation
  domain: TECHNICAL

  purpose: >
    生成AIを利用してソフトウェアの実装作業を支援する。

  inputs:
    - approved_design
    - implementation_plan
    - coding_standards
    - source_code
    - test_specification

  tasks:
    - analyze_requirements
    - generate_code
    - review_code
    - verify_implementation

  methods:
    - context_analysis
    - code_generation
    - static_analysis
    - automated_testing
    - human_review

  tool_capabilities:
    - source_code_analysis
    - code_generation
    - code_review
    - test_generation

  outcomes:
    - implementation_code
    - code_review_report
    - test_results

  controls:
    human_approval_required: true
    evidence_required: true
```

このYAMLは公式スキーマではなく、実務向けの提案である。

---

# 5. 関連国際規格

## 5.1 中核となる規格

| 規格 | 主な役割 |
|---|---|
| ISO/IEC/IEEE 12207:2026 | ソフトウェアライフサイクル |
| ISO/IEC/IEEE 15288:2023 | システムライフサイクル |
| ISO/IEC 42001:2023 | AIマネジメントシステム |
| ISO/IEC 23894:2023 | AIリスク管理 |
| ISO/IEC 22989:2022 | AI用語・概念 |
| ISO/IEC 23053:2022 | MLベースAIシステムの枠組み |
| ISO/IEC 5338:2023 | AIシステムライフサイクル |
| ISO/IEC 42005:2025 | AIシステム影響評価 |
| ISO/IEC 25010:2023 | 製品品質モデル |
| ISO/IEC/IEEE 29148:2018 | 要求エンジニアリング |
| ISO/IEC/IEEE 15289:2019 | ライフサイクル情報項目 |
| ISO/IEC/IEEE 24748-1:2024 | ライフサイクル管理 |

## 5.2 重要な役割分担

### ISO/IEC/IEEE 12207

ソフトウェアの取得、供給、開発、運用、保守、廃棄などを扱う。

AWI 26044では、これらのソフトウェアライフサイクルプロセスと生成AI能力の関係を整理する。

### ISO/IEC/IEEE 15288

システム全体のライフサイクルを扱う。

ソフトウェアだけでなく、ハードウェア、人間、運用環境、外部システムなども含む。

### ISO/IEC 42001

組織のAIマネジメントシステムを扱う。

AI利用方針、責任、リスク、評価、継続的改善を組織的に管理する。

### ISO/IEC 23894

AIに関するリスク管理のガイダンスを提供する。

### ISO/IEC 5338

AIシステムそのもののライフサイクルを扱う。

AWI 26044がソフトウェア開発に使う生成AIツールの能力を対象とするのに対し、5338はAIシステム自体を対象とする。

### ISO/IEC/IEEE 29148

AI活用要求、ツール要求、受入基準などの要求エンジニアリングに利用する。

### ISO/IEC/IEEE 15289

AI利用計画、実行記録、評価報告書などの情報項目の設計に利用する。

### ISO/IEC 25010

AIが支援して作成したソフトウェア成果物の品質評価に利用する。

---

# 6. AI能力分類モデル

以下は公式の確定サブプロセス一覧ではなく、実務向けの拡張分類である。

| ID | 能力分類 | 主な能力 |
|---|---|---|
| CAP-01 | Information Processing | 情報収集、要約、分類 |
| CAP-02 | Knowledge Retrieval | 検索、RAG、ナレッジ参照 |
| CAP-03 | Requirements Analysis | 要求抽出、矛盾検出 |
| CAP-04 | Architecture Design | アーキテクチャ設計 |
| CAP-05 | Modeling | UML、SysML、ER |
| CAP-06 | Code Analysis | 静的解析、依存関係解析 |
| CAP-07 | Code Generation | コード生成 |
| CAP-08 | Code Modification | 修正、リファクタリング |
| CAP-09 | Testing | テスト設計・生成 |
| CAP-10 | Verification | 適合性検証 |
| CAP-11 | Security Analysis | セキュリティ分析 |
| CAP-12 | Documentation | 文書生成・更新 |
| CAP-13 | Project Management | 計画・進捗・変更管理 |
| CAP-14 | Agent Orchestration | エージェント連携 |
| CAP-15 | Tool Integration | IDE、Git、CI/CD連携 |
| CAP-16 | Human Collaboration | レビュー、承認 |
| CAP-17 | Knowledge Management | ルール・知識管理 |
| CAP-18 | Quality Management | 品質評価・改善 |

## 6.1 能力と開発工程の対応

| 工程 | 主な能力 |
|---|---|
| 企画 | CAP-01、02、13 |
| 要求分析 | CAP-01、02、03、12、16 |
| アーキテクチャ | CAP-02、04、05、16 |
| 詳細設計 | CAP-04、05、12 |
| 実装 | CAP-06、07、08、15 |
| テスト | CAP-09、10、11 |
| 統合 | CAP-10、14、15 |
| リリース | CAP-10、13、16 |
| 保守 | CAP-02、06、08、11、12 |
| 全工程 | CAP-13、14、16、17、18 |

## 6.2 管理階層

以下の階層で管理する。

```text
Process
  |
  v
Task
  |
  v
Capability
  |
  v
Feature
  |
  v
Tool
  |
  v
Model
  |
  v
Evidence
```

製品やモデルが変更されても、プロセスと能力要求を維持できる設計とする。

---

# 7. AI Software Factoryへの適用

AI Software Factoryは、生成AIを単なるコード生成に使うのではなく、ソフトウェア開発全体を体系的に自動化・高度化する構想である。

基本構造：

```text
Human / Business Requirements
           |
           v
AI Development Orchestrator
           |
           +-- Requirements Agent
           +-- Architecture Agent
           +-- Design Agent
           +-- Implementation Agent
           +-- Testing Agent
           +-- Review Agent
           +-- Release Agent
           +-- Maintenance Agent
           |
           v
Engineering Toolchain
           |
           +-- Git
           +-- IDE
           +-- Build
           +-- CI/CD
           +-- Test
           +-- Repository
           |
           v
Engineering Artifacts
```

## 7.1 エージェント管理

| エージェント | 主な責任 | 成果物 |
|---|---|---|
| Requirements Agent | 要求分析 | Requirements Specification |
| Architecture Agent | アーキテクチャ | Architecture Description |
| Design Agent | 詳細設計 | Design Specification |
| Implementation Agent | 実装 | Source Code |
| Testing Agent | テスト | Test Specification / Results |
| Review Agent | 品質レビュー | Review Report |
| Release Agent | リリース準備 | Release Package |
| Maintenance Agent | 保守・影響分析 | Impact Analysis |

各エージェントに以下を定義する。

- 責任範囲
- 入力
- 実行可能な作業
- 利用可能なツール
- 出力
- 品質基準
- 禁止事項
- 承認条件
- エラー処理
- 実行記録

## 7.2 人間とAIの責任分担

| 作業 | AI | 人間 |
|---|---|---|
| 情報収集 | 実行 | 必要に応じ確認 |
| 文書草案 | 実行 | レビュー |
| 要求分析 | 支援 | 妥当性確認 |
| 設計提案 | 提案 | 決定 |
| コード生成 | 実行 | レビュー・承認 |
| テスト生成 | 実行 | 方針・結果確認 |
| リリース | 支援 | 最終承認 |

重要な設計変更、本番環境への操作などは人間による承認を必要とする。

---

# 8. 導入・運用ガイドライン

## 8.1 導入手順

1. 現状プロセスの把握
2. AI適用候補の抽出
3. 必要能力の定義
4. AIツールの評価・選定
5. AI利用プロセスの設計
6. 試験導入
7. 品質・リスク評価
8. 組織展開
9. 継続的改善

## 8.2 AIツール評価

| 分類 | 評価項目 |
|---|---|
| Functional | 必要作業の実行能力 |
| Quality | 正確性・完全性 |
| Context | コンテキスト処理 |
| Integration | IDE、Git、API、CI/CD |
| Security | アクセス制御・情報保護 |
| Privacy | データの取り扱い |
| Reliability | 安定性 |
| Explainability | 根拠・説明 |
| Traceability | 入出力・変更履歴 |
| Maintainability | 保守性 |
| Cost | 利用・運用コスト |
| Portability | 移行容易性 |

## 8.3 評価方法

1. 同一の課題を用意する。
2. 同一の要求仕様を提供する。
3. 同一のソースコードと開発規約を提供する。
4. 各ツールで作業を実施する。
5. 出力成果物を比較する。
6. 自動テストを実施する。
7. 静的解析を実施する。
8. 人間によるレビューを行う。
9. 時間とコストを測定する。
10. 結果を記録する。

## 8.4 品質指標

- Correctness
- Completeness
- Consistency
- Traceability
- Test Pass Rate
- Defect Density
- Review Rework Rate
- Security Findings
- Hallucination Rate
- Reproducibility
- Human Intervention Rate
- Task Completion Rate
- Lead Time
- Cost per Accepted Artifact

生成量だけではなく、検証に合格した成果物を基準として評価する。

---

# 9. ガバナンス・リスク管理

## 9.1 リスク一覧

| ID | リスク | 対策 |
|---|---|---|
| R-01 | 誤情報の生成 | 根拠確認 |
| R-02 | 要求の誤解 | 要求レビュー |
| R-03 | 不適切なコード | 自動テスト・レビュー |
| R-04 | 脆弱性の混入 | セキュリティ検査 |
| R-05 | 機密情報の漏洩 | 入力データ制限 |
| R-06 | 著作権・ライセンス問題 | ライセンス確認 |
| R-07 | AIへの過度な依存 | 人間による監督 |
| R-08 | モデル変更の影響 | バージョン管理 |
| R-09 | プロンプトインジェクション | 入力検証・権限制限 |
| R-10 | エージェントの誤操作 | 最小権限 |
| R-11 | 証拠・履歴の欠落 | 実行記録 |
| R-12 | ベンダーロックイン | 抽象化・移行計画 |

## 9.2 承認管理

| 対象 | 推奨管理 |
|---|---|
| 情報収集 | AI実行可 |
| 要求分析 | 人間確認 |
| 設計案 | 人間承認 |
| 重要設計変更 | 人間承認必須 |
| コード生成 | レビュー必須 |
| テスト | 結果確認 |
| リリース | 人間承認必須 |
| 本番変更 | 厳格な承認 |

## 9.3 AI実行記録

以下を記録する。

- Execution ID
- 実行日時
- Project ID
- Repository
- Commit SHA
- Agent ID / Version
- Model ID / Version
- Prompt ID / Version
- Task ID
- Inputs
- Outputs
- Verification Result
- Approval Status
- Evidence

記録によって、AIの実行と成果物を追跡できるようにする。

---

# 10. 成熟度モデル

以下は本ガイドライン独自の成熟度モデルである。

| レベル | 名称 | 状態 |
|---|---|---|
| 0 | Initial | AI利用未整備 |
| 1 | Individual | 個人利用 |
| 2 | Managed | チーム管理 |
| 3 | Standardized | 組織標準化 |
| 4 | Integrated | 工程統合 |
| 5 | Optimized | 定量評価・継続改善 |

評価観点：

- AI利用方針
- プロセス標準化
- ツール管理
- エージェント管理
- 人材育成
- 品質保証
- リスク管理
- トレーサビリティ
- 実行記録
- 継続的改善

---

# 11. 推奨管理資材

```text
ai-software-engineering/
├── overview/
│   ├── ai-software-engineering-overview.md
│   └── standards-mapping.md
├── governance/
│   ├── ai-governance-policy.md
│   ├── ai-usage-policy.md
│   ├── ai-risk-management.md
│   ├── ai-security-guideline.md
│   └── human-oversight-guideline.md
├── processes/
│   ├── project-processes/
│   ├── technical-processes/
│   ├── organizational-processes/
│   └── governance-processes/
├── capabilities/
│   ├── capability-model.md
│   ├── capability-catalog.yml
│   └── capability-evaluation.md
├── agents/
│   ├── agent-management.md
│   ├── agent-specification.md
│   └── agent-catalog.yml
├── tools/
│   ├── tool-selection-guideline.md
│   ├── tool-evaluation.md
│   └── tool-catalog.yml
├── quality/
│   ├── ai-quality-assurance.md
│   ├── quality-metrics.yml
│   └── verification-guideline.md
├── records/
│   ├── ai-execution-record.schema.json
│   ├── ai-approval-record.schema.json
│   └── ai-risk-register.yml
└── improvement/
    ├── maturity-assessment.md
    └── continuous-improvement.md
```

## 11.1 トレーサビリティ

```text
Standard
   |
   v
Process
   |
   v
Task
   |
   v
Capability Requirement
   |
   v
Tool / Model / Agent
   |
   v
Execution
   |
   v
Artifact
   |
   v
Verification
   |
   v
Evidence
   |
   v
Approval
```

重要な成果物には一意のIDを付与し、要求、設計、実装、テスト、検証、承認を追跡可能にする。

---

# 12. 実践上の設計原則

1. Process First — プロセスから設計する。
2. Capability Based — 必要能力に基づいてツールを選ぶ。
3. Human Accountability — 人間の責任を明確にする。
4. Evidence Based — 証拠に基づいて検証する。
5. Traceability — 成果物を追跡可能にする。
6. Risk Based — リスクに応じて自律性を制御する。
7. Quality First — 生成量より品質を重視する。
8. Tool Independent — 特定製品に依存しない。
9. Version Controlled — モデル・プロンプト・エージェントを管理する。
10. Continuous Improvement — 継続的に改善する。

避けるべきアンチパターン：

- AIツールを導入しただけでAI活用が進んだと判断する。
- コード生成量だけで生産性を評価する。
- AIの生成結果を無条件に採用する。
- 人間の承認範囲を定義しない。
- プロンプトやエージェントを管理しない。
- モデル変更の影響を評価しない。
- 成果物と実行履歴を関連付けない。
- AI生成テストだけで品質を保証する。
- 開発プロセスとAIエージェントを別々に管理する。
- 特定製品の機能を組織標準そのものにする。

---

# 13. 総合的な結論

ISO/IEC AWI 26044 / IEEE P26044は、生成AIをソフトウェアエンジニアリングに体系的に統合するための重要な標準化プロジェクトである。

その価値は、コード生成だけでなく、プロジェクト管理、要求分析、設計、実装、検証、保守、組織管理、ガバナンスまでを包括的に扱う点にある。

実務への適用では、次の組み合わせを推奨する。

- AWI 26044: AIツール能力とソフトウェア開発プロセスの統合
- ISO/IEC/IEEE 12207: ソフトウェアライフサイクル
- ISO/IEC/IEEE 15288: システムライフサイクル
- ISO/IEC 42001: 組織的なAIガバナンス
- ISO/IEC 23894: AIリスク管理
- ISO/IEC/IEEE 29148: 要求エンジニアリング
- ISO/IEC 25010: 品質評価
- ISO/IEC/IEEE 15289: 情報項目・記録管理

最も重要な原則は、AIツールを中心に開発プロセスを構築するのではなく、開発プロセスを中心にAIの能力を組み込むことである。

---

# 14. 公式情報・参考資料

## 中核規格

1. ISO/IEC AWI 26044  
   https://www.iso.org/standard/92419.html

2. IEEE P26044  
   https://standards.ieee.org/ieee/26044/12571/

3. ISO/IEC/IEEE 12207:2026  
   https://www.iso.org/standard/90219.html

4. ISO/IEC/IEEE 15288:2023  
   https://www.iso.org/standard/81702.html

## AIガバナンス・リスク

5. ISO/IEC 42001:2023  
   https://www.iso.org/standard/42001

6. ISO/IEC 23894:2023  
   https://www.iso.org/standard/77304.html

7. ISO/IEC 42005:2025  
   https://www.iso.org/standard/42005

8. ISO/IEC 22989:2022  
   https://www.iso.org/standard/74296.html

9. ISO/IEC 23053:2022  
   https://www.iso.org/standard/74438.html

10. ISO/IEC 5338:2023  
    https://www.iso.org/standard/81118.html

## ソフトウェアエンジニアリング

11. ISO/IEC/IEEE 29148  
    https://www.iso.org/standard/72089.html

12. ISO/IEC 25010:2023  
    https://www.iso.org/standard/25010

13. ISO/IEC 25002:2024  
    https://www.iso.org/standard/78175.html

14. ISO/IEC/IEEE 15289:2019  
    https://www.iso.org/standard/74909.html

15. ISO/IEC/IEEE 24748-1:2024  
    https://www.iso.org/standard/84709.html

## 国際的な実践資料

16. NIST AI Risk Management Framework  
    https://www.nist.gov/itl/ai-risk-management-framework

17. NIST AI 600-1 — Generative AI Profile  
    https://doi.org/10.6028/NIST.AI.600-1

---

# 15. 利用上の注意

本資料は2027年1月1日時点の公式公開情報に基づく。

本資料の内容は、以下の3種類に区別する。

- 公式情報: ISO・IEEEが公開する規格情報、名称、概要、適用範囲、進捗。
- 実務上の推奨: 本資料で提案した能力分類、YAML、成熟度モデル、管理資材。
- 適合性判断: 正式な規格本文と有効な関連規格に基づいて実施する。

AWI 26044の正式な規格本文が公開された段階で、プロセス構造、用語、サブプロセス、関連規格との対応関係を再確認し、本ガイドラインを更新する。