# ドキュメント案内

このディレクトリでは、ソフトウェア開発標準、開発プロセス、成果物、AIエージェント開発、および関連する国際規格・技術資料を管理します。

文書と機械可読な設計情報の配置は、[文書・設計データ管理規約](00-governance/document-management.md)に従います。`docs/` には人が読むMarkdownを置き、設計情報の正本となるYAMLと検証用スキーマはリポジトリ直下の `design-model/` と `schemas/` で管理します。YAMLから生成したMarkdownは、対応する文書領域の `generated/` に置きます。

製品・要求モデルに利用できるスキーマと命名規約は、[製品・要求モデルのスキーマ](../schemas/design-model/01-product/README.md)を参照してください。

## 推奨する構成

今後は、[docs の構成ガイド](13-references/research/app-dev-standard/docs-structure.md)の「最もおすすめする docs フォルダ構成」に沿って、文書の目的ごとに以下の領域を整備します。必要な文書・フォルダから段階的に作成し、まだ存在しない領域を作成済みとして扱わないでください。

| ディレクトリ | 管理する情報 |
| --- | --- |
| `00-governance/` | プロジェクト統治、開発原則、各種標準、変更・文書・品質管理 |
| `01-product/` | 製品ビジョン、ステークホルダー、要求、ユースケース、業務ルール、受入条件 |
| `02-architecture/` | システム構造、各種アーキテクチャ、設計原則、アーキテクチャ判断（ADR） |
| `03-design/` | モジュール、コンポーネント、API、DB、UI/UXなどの技術設計 |
| `04-specifications/` | API、DB、データモデル、インターフェース、設定、イベント、プロトコルの仕様 |
| `05-development/` | 開発環境、セットアップ・ビルド・コーディング手順、Git・レビュー規約 |
| `06-quality/` | 品質基準、テスト戦略・計画・ケース、品質ゲート、検証結果 |
| `07-release/` | リリース戦略・計画、デプロイ、移行、ロールバック、リリースノート |
| `08-operations/` | 運用手順、Runbook、監視、障害対応、バックアップ、保守 |
| `09-project-management/` | ロードマップ、マイルストーン、スケジュール、リスク、依存関係、報告 |
| `10-ai-development/` | AI開発方針、エージェント統制・協調、コンテキスト、委譲、検証・評価 |
| `11-guides/` | チュートリアル、How-to、解説、トラブルシューティング |
| `12-work/` | エピック・機能単位の仕様、計画、調査、提案、タスク、レビュー |
| `13-references/` | 外部規格、技術資料、調査資料、用語集 |
| `archive/` | 廃止・置換済みの資料 |

これらは個別の開発プロジェクトで利用する推奨構成です。すべての領域を最初から作る必要はありません。正式な仕様の正本を一か所に定め、提案・作業中の資料や参考資料と混同しないようにしてください。AIツールが自動で読み込む指示・設定ファイルは、`docs/` 内の説明文書とは分け、各ツールが認識する場所に配置します。

### 推奨ディレクトリ構成例

以下は、[docs の構成ガイド](13-references/research/app-dev-standard/docs-structure.md)に基づく、中〜大規模・AI並列開発に対応した配置例です。このリポジトリに現在存在する構成を示すものではありません。プロジェクトの規模と必要性に応じて、必要な文書・フォルダから段階的に整備してください。構成の設計意図や詳細な運用ルールは、構成ガイドを参照してください。

```text
docs/
│
├── README.md
│
├── 00-governance/                  # 00. プロジェクト統治
│   ├── project-charter.md
│   ├── development-principles.md
│   ├── engineering-standards.md
│   ├── coding-standards.md
│   ├── security-policy.md
│   ├── change-management.md
│   ├── document-management.md
│   └── quality-policy.md
│
├── 01-product/                     # 01. 製品・要求管理
│   ├── vision/
│   ├── stakeholders/
│   ├── requirements/
│   │   ├── business-requirements/
│   │   ├── stakeholder-requirements/
│   │   ├── functional-requirements/
│   │   └── non-functional-requirements/
│   ├── use-cases/
│   ├── user-stories/
│   ├── business-rules/
│   └── acceptance-criteria/
│
├── 02-architecture/                # 02. アーキテクチャ
│   ├── architecture-overview.md
│   ├── generated/                   # 設計情報から生成したMarkdown
│   ├── principles/
│   ├── system-context/
│   ├── logical-architecture/
│   ├── application-architecture/
│   ├── infrastructure-architecture/
│   ├── data-architecture/
│   ├── security-architecture/
│   ├── integration-architecture/
│   ├── deployment-architecture/
│   └── decisions/                  # ADR
│
├── 03-design/                      # 03. 技術設計
│   ├── generated/                   # 設計情報から生成したMarkdown
│   ├── module-design/
│   ├── component-design/
│   ├── api-design/
│   ├── database-design/
│   ├── ui-ux-design/
│   ├── interface-design/
│   ├── algorithm-design/
│   └── data-flow-design/
│
├── 04-specifications/              # 04. 仕様・技術リファレンス
│   ├── generated/                   # 設計情報から生成したMarkdown
│   ├── api/
│   ├── database/
│   ├── data-models/
│   ├── interfaces/
│   ├── configuration/
│   ├── error-codes/
│   ├── events/
│   └── protocols/
│
├── 05-development/                 # 05. 開発管理
│   ├── development-environment/
│   ├── setup-guides/
│   ├── build-guides/
│   ├── coding-guides/
│   ├── branching-strategy.md
│   ├── git-workflow.md
│   ├── pull-request-policy.md
│   ├── code-review-policy.md
│   ├── parallel-development/
│   └── implementation-guides/
│
├── 06-quality/                     # 06. 品質保証
│   ├── quality-standards/
│   ├── test-strategy/
│   ├── test-plans/
│   ├── test-cases/
│   ├── test-data/
│   ├── automation/
│   ├── security-testing/
│   ├── performance-testing/
│   ├── accessibility-testing/
│   ├── quality-gates/
│   └── verification-results/
│
├── 07-release/                     # 07. リリース管理
│   ├── release-strategy.md
│   ├── release-plans/
│   ├── deployment-guides/
│   ├── migration-guides/
│   ├── rollback-guides/
│   └── release-notes/
│
├── 08-operations/                  # 08. 運用・保守
│   ├── operations-guides/
│   ├── runbooks/
│   ├── monitoring/
│   ├── logging/
│   ├── backup-recovery/
│   ├── incident-management/
│   ├── troubleshooting/
│   └── maintenance/
│
├── 09-project-management/          # 09. プロジェクト管理
│   ├── roadmap/
│   ├── milestones/
│   ├── schedules/
│   ├── risks/
│   ├── issues/
│   ├── dependencies/
│   └── reports/
│
├── 10-ai-development/              # 10. AI開発管理
│   ├── ai-development-policy.md
│   ├── agent-governance.md
│   ├── agent-roles/
│   ├── agent-responsibilities/
│   ├── agent-coordination/
│   ├── context-management/
│   ├── task-delegation/
│   ├── parallel-execution/
│   ├── conflict-resolution/
│   ├── verification-policy/
│   ├── human-approval/
│   └── evaluation/
│
├── 11-guides/                      # 11. 利用・学習ガイド
│   ├── tutorials/
│   ├── how-to/
│   ├── explanations/
│   └── troubleshooting/
│
├── 12-work/                        # 12. 個別開発作業
│   ├── epics/
│   ├── features/
│   ├── tasks/
│   ├── plans/
│   ├── research/
│   ├── proposals/
│   └── reviews/
│
├── 13-references/                  # 13. 外部・内部参照資料
│   ├── external-standards/
│   ├── technical-references/
│   ├── research/
│   └── glossary/
│
└── archive/                        # 廃止・保存資料
    ├── deprecated/
    └── superseded/
```

## 現在の資料

現在このリポジトリの `docs/` で整備されているのは、主に `13-references/research/` 以下の調査・参照資料です。上記の他の領域は、今後それぞれの文書が必要になった時点で作成します。

### 製品・要求モデル

- [製品・要求データモデル](01-product/product-data-model.md)

### アプリケーション開発標準に関する調査資料

- [開発フェーズ](13-references/research/app-dev-standard/0.app-dev-phases.md)
- [開発ライフサイクル標準](13-references/research/app-dev-standard/1.application-development-lifecycle-standard.md)
- [開発プロセス・マスター](13-references/research/app-dev-standard/2.1.application-development-process-master.md)
- [開発プロセス・カタログ](13-references/research/app-dev-standard/2.application-development-process-catalog.md)
- [開発成果物カタログ](13-references/research/app-dev-standard/3.development-artifact-catalog.md)
- [開発ガバナンス標準](13-references/research/app-dev-standard/4.development-governance-standard.md)
- [フェーズゲートと完了条件](13-references/research/app-dev-standard/5.phase-gate-and-definition-of-done-standard.md)
- [エンジニアリング標準](13-references/research/app-dev-standard/6.engineering-standards.md)
- [ソフトウェア開発標準カタログ](13-references/research/app-dev-standard/software-development-standards-catalog.md)
- [docs の構成ガイド](13-references/research/app-dev-standard/docs-structure.md)

### AIエージェント・AI開発

- [AIエージェントと並列開発の標準](13-references/research/ai-agent-and-parallel-dev-standard/ai-agent-and-parallel-development-standard.md)
- [AIエージェントオーケストレーターのアーキテクチャ標準](13-references/research/ai-agent-and-parallel-dev-standard/ai-agent-orchestrator-architecture-standard.md)
- [AIエージェントオーケストレーター](13-references/research/ai-agent-and-parallel-dev-standard/ai-agent-orchestrator.md)
- [AI開発カスタマイズ標準](13-references/research/ai-dev/ai-development-customization-standard.md)

### 国際規格・モデリング・プロンプト

- [ISO/IEC/IEEE 12207 実装ガイドライン](13-references/research/iso-iec-ieee-12207/iso-iec-ieee-12207-implementation-guideline.md)
- [ISO/IEC/IEEE 12207 情報要素ガイドライン](13-references/research/iso-iec-ieee-12207/iso-iec-ieee-12207-information-element-guideline.md)
- [ISO/IEC/IEEE 15289 実践ガイドライン](13-references/research/iso-iec-ieee-15289/iso-iec-ieee-15289-practical-guideline.md)
- [ISO/IEC/IEEE 26514 実践ガイドライン](13-references/research/iso-iec-ieee-26514/iso-iec-ieee-26514-practical-guideline.md)
- [ISO/IEC/IEEE 29148 実装ガイドライン](13-references/research/iso-iec-ieee-29148/iso-iec-ieee-29148-implementation-guideline.md)
- [ISO/IEC/IEEE 29148 要求エンジニアリングガイドライン](13-references/research/iso-iec-ieee-29148/iso-iec-ieee-29148-requirements-engineering-guideline.md)
- [ISO/IEC/IEEE 29148 要求モデル](13-references/research/iso-iec-ieee-29148/iso-iec-ieee-29148-requirements-model.md)
- [ISO/IEC/IEEE 29148 要求品質チェックリスト](13-references/research/iso-iec-ieee-29148/iso-iec-ieee-29148-requirements-quality-checklist.md)
- [ISO/IEC/IEEE 29148 トレーサビリティガイドライン](13-references/research/iso-iec-ieee-29148/iso-iec-ieee-29148-traceability-guideline.md)
- [ISO/IEC/IEEE 42010 アーキテクチャ記述ガイドライン](13-references/research/iso-iec-ieee-42010/iso-iec-ieee-42010-architecture-description-guideline.md)
- [KerMLガイドライン](13-references/research/kerml/kerml-guideline.md)
- [SysMLモデリングガイドライン](13-references/research/sysml/sysml-modeling-guideline.md)
- [プロンプト資料](13-references/research/prompts/prompts.md)

## 文書の追加・更新

- 文書は推奨構成の目的に合う領域へ配置し、追加時にはこの案内のリンクも更新してください。
- 設計情報のYAML、スキーマ、生成Markdownの配置・更新・検証には、[文書・設計データ管理規約](00-governance/document-management.md)を適用してください。
- 正式な要求・設計・運用仕様は各領域に正本を置き、`12-work/` の作業資料や `13-references/` の参考資料には正本を複製せず参照を記載してください。
- 提案・作業中・承認済みなどの状態を明確にし、廃止・置換した文書は履歴を保ったうえで `archive/` に整理してください。
- 参照資料を扱う場合は出典と適用範囲を明記し、参照元の内容と本リポジトリ独自の標準・推奨事項を区別してください。
