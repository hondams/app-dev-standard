# **生成AIエージェントを活用するソフトウェア開発向け docs フォルダ構成の推奨案**

## **1. 結論**

生成AIエージェントを複数活用し、Gitを中心に並列開発するのであれば、従来型の「要件定義書・基本設計書・詳細設計書を格納する docs」では不十分です。

おすすめは、**ソフトウェアの開発ライフサイクル、アーキテクチャ、仕様、技術設計、開発計画、品質保証、運用、AIエージェントの作業ルールを体系的に管理する構成**です。

特に重要なのは、次の7つを分離することです。

1. **Product**：何を作るのか。製品の目的・要求・仕様。
2. **Architecture**：どのような構造で実現するのか。
3. **Design**：具体的にどのように実装するのか。
4. **Development**：どのような手順・計画で開発するのか。
5. **Quality**：何を満たせば品質が保証されるのか。
6. **Operations**：どのようにリリース・運用・保守するのか。
7. **AI Agents**：AIエージェントがどのようなルールで、どの範囲を担当するのか。

さらに、これらを単に分類するだけではなく、各文書の正本（Single Source of Truth）、依存関係、変更管理、承認状態を明確にすることが重要です。

私の推奨は、**docsを情報の種類ごとに分割し、AIエージェント向けの指示・コンテキストを別途管理するハイブリッド構成**です。

## **2. Web上の事例・標準的な考え方の比較**

調査した情報を整理すると、docsの構成方法には大きく8つの考え方があります。

| 構成方式       | 分類の基準                                 | 長所                 | 短所                  |
| ---------- | ------------------------------------- | ------------------ | ------------------- |
| 文書種別型      | 要件・設計・テストなど                           | 正本が明確              | 文書が増えると階層が深くなる      |
| 開発ライフサイクル型 | 企画・分析・開発・運用                           | 工程との対応がよい          | 複数工程に関係する文書の置き場が難しい |
| ドメイン型      | 認証・決済・顧客など                            | 機能単位で探しやすい         | 横断的な標準を管理しにくい       |
| 対象読者型      | 開発者・利用者・運用者                           | 読者にとって分かりやすい       | 同じ仕様が重複しやすい         |
| Diátaxis型  | Tutorial・How-to・Reference・Explanation | 技術ドキュメントの品質を整理しやすい | プロジェクト管理文書には不十分     |
| 状態管理型      | Draft・Active・Archived                 | 変更・承認・廃止を管理しやすい    | 文書の意味による分類を別途必要とする  |
| コード隣接型     | ソースコード・モジュール単位                        | 実装との距離が近い          | システム全体の情報が分散する      |
| ハイブリッド型    | 文書種別＋ドメイン＋状態                          | 複数の目的に対応できる        | 分類ルールが必要            |

### **2.1 文書種別型**

一般的なソフトウェア開発プロジェクトで採用しやすい構成です。

```
docs/
├── requirements/
├── architecture/
├── design/
├── api/
├── database/
├── testing/
├── operations/
└── decisions/
```

要件、アーキテクチャ、API、テストなどの正本を明確にできることがメリットです。

今回のように複数のAIエージェントが異なる領域を担当する場合、文書の責任範囲を明確にしやすい方式です。

### **2.2 開発ライフサイクル型**

```
docs/
├── 01-planning/
├── 02-requirements/
├── 03-analysis/
├── 04-architecture/
├── 05-design/
├── 06-implementation/
├── 07-testing/
├── 08-release/
└── 09-operations/
```

工程と文書の対応が分かりやすく、開発プロセス標準との整合性を取りやすい構成です。

ただし、アーキテクチャ標準やデータモデルなど、複数工程で継続的に参照する文書が工程別に分散する問題があります。

**工程管理には向いていますが、正本の配置場所としては単独採用をおすすめしません。**

### **2.3 ドメイン型**

```
docs/
├── domains/
│   ├── authentication/
│   ├── users/
│   ├── billing/
│   └── notifications/
└── shared/
```

機能ごとに要求・設計・仕様・テストをまとめる方式です。

大規模な開発やマイクロサービス、複数チームによる並列開発と相性がよいです。

ただし、共通アーキテクチャや全体のセキュリティ方針などを別途管理する必要があります。

### **2.4 Diátaxis型**

Diátaxis は、技術文書を4つの目的で分類する考え方です。

**Tutorials**

学習するための文書

初心者向けの導入、チュートリアル。

**How-to guides**

作業を実行するための文書

環境構築、デプロイ、障害対応。

**Reference**

事実・仕様を確認する文書

API、設定値、データ定義。

**Explanation**

背景・理由を理解する文書

アーキテクチャの背景、設計思想。

これは開発プロジェクトの全体管理構造というより、技術文書の内容と品質を整理するために採用するのが効果的です。

[image](https://www.google.com/s2/favicons?domain=https://github.com\&sz=32)

GitHub+1



### **2.5 状態管理型**

```
docs/
├── proposals/
├── active/
├── deprecated/
└── archive/
```

文書のライフサイクルを管理する考え方です。

ただし、文書の分類と状態を同じフォルダ階層にすると、アーキテクチャ文書なのか、要件文書なのかが分かりにくくなります。

そのため、状態は原則として文書のメタデータで管理し、提案・変更案件だけを独立した管理領域に置くことを推奨します。

### **2.6 コード隣接型**

```
src/
├── modules/
│   ├── authentication/
│   │   ├── AGENTS.md
│   │   └── README.md
│   └── billing/
│       ├── AGENTS.md
│       └── README.md
```

コードと密接に関係する仕様・ルールを、対象モジュールの近くに配置します。

AIエージェントが特定のモジュールを変更するときに、必要な情報を発見しやすくなります。

ただし、全体アーキテクチャなどは `docs/` に一元管理し、モジュール固有の情報だけをコードの近くに配置するのがよいでしょう。

### **2.7 AIエージェント中心型**

近年のAI開発リポジトリでは、次のような情報を明確に分離する考え方が見られます。

- Instructions：常時適用するルール
- Context：プロジェクトの背景・仕様
- Agents：専門エージェントの定義
- Skills：再利用可能な作業手順
- Workflows：定型的な開発作業
- Hooks：特定イベントで実行する処理
- Verification：テスト・検証・品質ゲート

MicrosoftのAI Native Development関連資料でも、リポジトリ共通の指示、パス別指示、プロンプト、Skills、専門エージェント、Hooksを別の仕組みとして整理しています。

[image](https://www.google.com/s2/favicons?domain=https://github.com\&sz=32)

GitHub+2



この考え方は、今回の目的に特に重要です。

## **3. AIエージェント開発において特に重要な設計原則**

フォルダ構成を決める前に、次の原則を採用することをおすすめします。

### **原則1：AIへの指示とプロジェクトの正式仕様を分離する**

例えば、次のように分けます。

| 管理対象         | 配置先                  | 役割           |
| ------------ | -------------------- | ------------ |
| 全エージェント共通ルール | `AGENTS.md`          | 常時適用する指示     |
| エージェント固有の設定  | `.agents/` 等         | エージェントの役割・能力 |
| 正式な要求仕様      | `docs/product/`      | 製品の正本        |
| 正式な設計仕様      | `docs/architecture/` | システム構造の正本    |
| 技術的な作業手順     | `docs/guides/`       | 実行方法         |
| 個別の開発計画      | `docs/work/`         | タスク・作業単位の情報  |

`AGENTS.md` にすべての仕様やルールを詰め込むのは避けます。

AGENTS.mdはエージェントの入口として機能させ、詳細情報は必要な文書を参照させる構造が適しています。

[image](https://www.google.com/s2/favicons?domain=https://thegoo.github.io\&sz=32)

The Developer Reference+2



### **原則2：正式な仕様と作業中の仕様を区別する**

複数エージェントが並列開発すると、作業中の仕様と正式な仕様が混在する危険があります。

例えば、

- 正式承認済みの認証仕様
- 変更提案中の認証仕様
- AIが作成した実装計画
- 実装途中のメモ

これらを同じ場所に同じ扱いで置いてはいけません。

正式仕様は変更管理の対象とし、提案・検討資料は別に管理するべきです。

### **原則3：意思決定の履歴を残す**

アーキテクチャの重要な判断はADR（Architecture Decision Record）で管理します。

例えば、

```
docs/architecture/decisions/
├── 0001-adopt-modular-monolith.md
├── 0002-adopt-postgresql.md
├── 0003-adopt-rest-api.md
└── 0004-adopt-event-driven-processing.md
```

ADRには少なくとも次を記載します。

- 背景・課題
- 決定事項
- 検討した代替案
- 決定理由
- 影響・トレードオフ
- ステータス
- 関連する仕様・実装

これにより、AIエージェントが過去の決定を知らずに、同じ議論を繰り返したり、既存方針と矛盾する設計を提案したりするリスクを減らせます。

### **原則4：作業単位のコンテキストを独立させる**

並列開発では、エージェントごとに作業範囲を明確にする必要があります。

例えば、

```
docs/work/
├── epics/
├── features/
├── tasks/
├── plans/
└── reviews/
```

ここでは正式仕様を複製せず、正式仕様への参照を持たせます。

また、各作業に担当エージェント、変更対象、依存関係、完了条件、検証結果を記録できるようにします。

## **4. 最もおすすめする docs フォルダ構成**

ここまでの比較を踏まえ、次の構成を推奨します。



推奨構成

中〜大規模・AI並列開発対応



```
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

これはすべてのフォルダを最初から作るという意味ではありません。プロジェクトの規模と必要性に応じて段階的に導入します。

### **4.1 各フォルダの役割と管理対象**

| フォルダ                    | 管理する情報           | 主な正本            |
| ----------------------- | ---------------- | --------------- |
| `00-governance`         | プロジェクトの統治・規約     | 開発原則・標準         |
| `01-product`            | 製品の目的・要求・業務仕様    | PRD・要求仕様        |
| `02-architecture`       | システム全体の構造・設計判断   | アーキテクチャ仕様・ADR   |
| `03-design`             | 実装に必要な技術設計       | 詳細設計            |
| `04-specifications`     | 外部・内部インターフェースの契約 | API・DB・データ仕様    |
| `05-development`        | 開発者向けの開発方法       | 開発手順・Git規約      |
| `06-quality`            | 品質保証・検証          | テスト仕様・品質基準      |
| `07-release`            | リリース・移行          | リリース計画          |
| `08-operations`         | 本番運用・保守          | 運用手順・Runbook    |
| `09-project-management` | 全体計画・進捗・リスク      | ロードマップ          |
| `10-ai-development`     | AIエージェントの開発統制    | AI開発規約          |
| `11-guides`             | 学習・作業手順・解説       | Tutorial・How-to |
| `12-work`               | 個別の変更・開発案件       | Feature仕様・作業計画  |
| `13-references`         | 参考資料・用語          | 参照資料            |
| `archive`               | 廃止・旧版            | 保存資料            |

### **4.2 特に重要なフォルダ**

`00-governance`

プロジェクト全体に適用するルールを管理します。

ここには、開発ライフサイクル標準、成果物管理、工程完了基準、変更管理、品質管理などを配置します。

なお、あなたが構築している `app-dev-standard` のような開発標準リポジトリと、個々のソフトウェアプロジェクトの規約は区別するべきです。

開発標準リポジトリが標準の正本を持ち、各ソフトウェアプロジェクトは適用する標準のバージョンと例外を管理する方式をおすすめします。

`02-architecture`

システム全体の構造と、重要な技術判断を管理します。

特にADRは、単なる設計書ではなく、意思決定の履歴として扱います。決定が変更された場合は旧ADRを消さず、新しいADRから置き換え関係を記録します。

[image](https://www.google.com/s2/favicons?domain=https://gds-way.digital.cabinet-office.gov.uk\&sz=32)

The GDS Way+2



`04-specifications`

APIやデータベースなどのインターフェース契約を管理します。

並列開発では、複数のエージェントが同時にフロントエンド、バックエンド、外部連携を実装することがあります。

そのため、実装開始前にインターフェース仕様を確定し、契約を共有することが重要です。

`10-ai-development`

AIエージェントの作業ルールを管理します。

ただし、ここに置くのはAI開発の正式な方針・説明文書です。実際に各AIツールが自動読み込みする指示ファイルは、リポジトリルートやツール固有ディレクトリに配置します。

`12-work`

並列開発の中心となる作業領域です。

Featureごとに仕様、技術計画、タスク、調査結果、レビュー結果をまとめられるようにします。

GitのブランチやIssueと対応付け、作業単位を明確にすることをおすすめします。

## **5. 生成AIエージェント用ファイルは docs の外にも配置する**

これは特に重要です。

`docs/` は人間とAIの両方が参照する正式なプロジェクト情報を管理する場所です。

一方、AIツールが自動的に読み込む指示・設定・実行定義は、それぞれのツールが認識する場所に配置する必要があります。

推奨するリポジトリ全体の構成は以下です。

```
project-root/
│
├── AGENTS.md
├── CLAUDE.md
├── GEMINI.md
│
├── README.md
├── CONTRIBUTING.md
├── SECURITY.md
│
├── .github/
│   ├── copilot-instructions.md
│   ├── instructions/
│   ├── agents/
│   ├── prompts/
│   └── workflows/
│
├── .agents/
│   └── skills/
│
├── .claude/
│   ├── agents/
│   ├── rules/
│   ├── skills/
│   └── settings.json
│
├── .codex/
│   ├── agents/
│   └── config.toml
│
├── docs/
│   └── (前述の構成)
│
├── src/
├── tests/
├── scripts/
├── infrastructure/
│
└── .gitignore
```

各ファイル・フォルダの役割は次のとおりです。

| 配置                                | 管理対象                 |
| --------------------------------- | -------------------- |
| `AGENTS.md`                       | 共通エージェント指示           |
| `CLAUDE.md`                       | Claude Code用の入口・追加指示 |
| `GEMINI.md`                       | Gemini CLI用の入口・追加指示  |
| `.github/copilot-instructions.md` | GitHub Copilot共通指示   |
| `.github/instructions/`           | Copilotのパス別指示        |
| `.github/agents/`                 | Copilotの専門エージェント     |
| `.github/prompts/`                | 再利用可能なプロンプト          |
| `.agents/skills/`                 | 複数ツールで共有するSkills     |
| `.claude/agents/`                 | Claude Codeの専門エージェント |
| `.claude/rules/`                  | Claude Codeの条件別ルール   |
| `.claude/skills/`                 | Claude CodeのSkills   |
| `.codex/`                         | Codex固有の設定・エージェント    |

この構成はツールの対応状況に応じて調整が必要です。すべてのAIツールが同じファイル名・配置を認識するわけではありません。GitHub Copilotはリポジトリ共通指示とパス別指示を別々に扱います。

[image](https://www.google.com/s2/favicons?domain=https://docs.github.com\&sz=32)

GitHub Docs+3



### **AGENTS.md の重要な設計**

私がおすすめするのは、AGENTS.mdを巨大な規約集にしないことです。

```
AGENTS.md
  ├── プロジェクト概要
  ├── 開発環境
  ├── 基本ルール
  ├── 禁止事項
  ├── Git作業ルール
  ├── テスト・検証ルール
  ├── docs/ の構成
  ├── 参照すべき正式仕様
  └── 作業開始・完了時の手順
```

詳細なルールはdocsやパス別指示に分割し、AGENTS.mdから参照させます。

これにより、すべてのエージェントに大量の情報を常時読み込ませることを避けられます。

[image](https://www.google.com/s2/favicons?domain=https://github.com\&sz=32)

GitHub+1



## **6. GitHub Spec Kitから取り入れるべき仕組み**

今回の構成を考えるうえで、特に参考になるのが GitHub Spec Kit です。

Spec Kitは、AIエージェントによる仕様駆動開発（Spec-Driven Development）を支援するオープンソースのツールキットです。

[image](https://www.google.com/s2/favicons?domain=https://github.com\&sz=32)

GitHub+1



特徴は、Featureごとに開発成果物を管理することです。

代表的な成果物は以下です。

```
feature-name/
├── spec.md
├── plan.md
├── tasks.md
├── research.md
├── data-model.md
├── contracts/
└── quickstart.md
```

それぞれの意味は次のとおりです。

| ファイル            | 目的            |
| --------------- | ------------- |
| `spec.md`       | 何を実現するか       |
| `plan.md`       | どの技術・方式で実現するか |
| `tasks.md`      | 何を実装するか       |
| `research.md`   | 調査結果・技術的検討    |
| `data-model.md` | データモデル        |
| `contracts/`    | インターフェース契約    |
| `quickstart.md` | 実行・検証手順       |

また、Spec Kitでは以下の開発フローが用意されています。

## **Specification-Driven Development**

1. **Constitution**

   プロジェクトの基本原則を確立
2. **Specify**

   要求・機能仕様を定義
3. **Clarify**

   不明確な要求を解消
4. **Plan**

   技術的な実現計画を作成
5. **Tasks**

   実装可能なタスクに分解
6. **Analyze**

   成果物間の整合性を検証
7. **Implement**

   AIエージェントが実装
8. **Converge**

   仕様・計画・実装の一致を確認

GitHub Spec Kitの本格的な開発フローを簡略化して表示しています。

[image](https://www.google.com/s2/favicons?domain=https://github.com\&sz=32)

GitHub+1

### **私の推奨**

この考え方を、先ほどの `12-work/` に取り入れます。

例えば、

```
docs/
└── 12-work/
    └── features/
        ├── F001-user-authentication/
        │   ├── README.md
        │   ├── spec.md
        │   ├── clarification.md
        │   ├── plan.md
        │   ├── research.md
        │   ├── tasks.md
        │   ├── data-model.md
        │   ├── contracts/
        │   ├── test-plan.md
        │   └── verification.md
        │
        └── F002-user-management/
            ├── README.md
            ├── spec.md
            ├── plan.md
            ├── tasks.md
            └── verification.md
```

ただし、Featureの仕様が正式承認された後は、全体の正式仕様との関係を明確にします。

Feature内の仕様と `01-product/` の正式要求仕様が二重管理にならないよう、Feature仕様は変更案件の管理単位、正式な要求仕様は製品全体の正本、という役割分担を推奨します。

## **7. フォルダ構成を設計する際の重要な注意点**

### **7.1 フォルダを増やしすぎない**

最初から大量の空フォルダを作ると、AIエージェントが配置場所を判断しにくくなります。

以下のルールを採用してください。

- 実際に文書が必要になったときにフォルダを作る。
- 1つの文書しか存在しない場合は、無理に階層を増やさない。
- 同じ意味のフォルダを複数作らない。
- フォルダごとに管理目的を定義する。
- README.mdで配置ルールを明確にする。

### **7.2 正本を重複させない**

例えば、API仕様を次の3か所に複製するのは避けます。

```
docs/02-architecture/api.md
docs/03-design/api.md
docs/04-specifications/api.md
```

APIの正式な契約仕様は `04-specifications/api/` に置きます。

アーキテクチャ文書や設計文書からは、その正本を参照します。

### **7.3 文書のステータスを統一する**

各正式文書には、次のようなメタデータを持たせることをおすすめします。

```
---
document_id: SPEC-AUTH-001
title: Authentication Specification
document_type: specification
status: approved
version: 1.0
owner: architecture-team
created_at: 2026-12-13
updated_at: 2026-12-13
related_documents:
  - ADR-0001
---
```

推奨するステータスは以下です。

| ステータス        | 意味        |
| ------------ | --------- |
| `draft`      | 作成中       |
| `in-review`  | レビュー中     |
| `approved`   | 承認済み      |
| `active`     | 適用中       |
| `deprecated` | 廃止予定・非推奨  |
| `superseded` | 後継文書に置換済み |
| `archived`   | 保存済み      |

`approved` と `active` は同義ではありません。承認された文書が、必ずしも現時点で適用中とは限らないためです。

### **7.4 文書間のトレーサビリティを確保する**

AIエージェントを活用するなら、次の関係を追跡できることが重要です。

**要求仕様**

Requirement ID

**アーキテクチャ・技術設計**

Architecture / Design ID

**Feature・実装タスク**

Feature ID / Task ID

**ソースコード・テスト**

Implementation / Test ID

**検証結果・完了判定**

Verification / Evidence

これにより、要求が実装されているか、テストされているか、変更によって影響を受ける文書は何かを追跡できます。

## **8. 最終的なおすすめと導入優先順位**

私なら、次の順序で導入します。

| 優先順位 | 対象                             | 理由              |
| ---- | ------------------------------ | --------------- |
| 1    | `AGENTS.md`                    | AIエージェントの共通ルール  |
| 2    | `00-governance/`               | 開発統治・正本管理       |
| 3    | `01-product/`                  | 要求の明確化          |
| 4    | `02-architecture/`             | 全体設計の確立         |
| 5    | `04-specifications/`           | 並列開発のインターフェース統一 |
| 6    | `12-work/`                     | Feature単位の並列開発  |
| 7    | `05-development/`              | 開発・Gitの共通ルール    |
| 8    | `06-quality/`                  | 検証・完了判定         |
| 9    | `03-design/`                   | 詳細設計            |
| 10   | `10-ai-development/`           | エージェント統制の高度化    |
| 11   | `07-release/`・`08-operations/` | リリース・運用         |
| 12   | その他                            | プロジェクトに応じて追加    |

なお、実際には要件定義・アーキテクチャ設計・詳細設計・品質設計を並行して進めることもできます。この順序は導入の優先順位であり、開発工程の順序ではありません。

## **9. 参考にした主要資料**

今回の構成を検討する際に参考になる資料です。

| 資料                                                                                                                                                                                                                                                          | 参考にすべき内容                 |
| ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------ |
| [GitHub Spec Kit](https://github.com/github/spec-kit?utm_source=chatgpt.com)                                                                                                                                                                                | 仕様駆動開発・Feature単位の成果物管理   |
| [Spec Kit Agentic SDD](https://github.com/github/spec-kit/blob/main/docs/reference/agentic-sdd.md?utm_source=chatgpt.com)                                                                                                                                   | AIによる仕様・計画・タスク・実装の連携     |
| [Microsoft Learn AI Native Development](https://github.com/microsoft/learn-ai-native-dev/blob/main/docs/harness.md?utm_source=chatgpt.com)                                                                                                                  | AIエージェントの指示・Skills・Hooks |
| [GitHub Copilot Custom Instructions](https://docs.github.com/en/copilot/how-tos/copilot-in-your-ide/customize-copilot/configure-custom-instructions/add-repository-instructions-in-your-ide?tool=visualstudio\&utm_medium=referral\&utm_source=chatgpt.com) | リポジトリ共通・パス別の指示管理         |
| [Martin Fowler - Architecture Decision Record](https://martinfowler.com/bliki/ArchitectureDecisionRecord.html?utm_source=chatgpt.com)                                                                                                                       | アーキテクチャ決定記録              |
| [GDS Architecture Decisions](https://gds-way.digital.cabinet-office.gov.uk/standards/architecture-decisions.html?utm_source=chatgpt.com)                                                                                                                    | ADRのステータスと記録方式           |
| [Diátaxis Documentation Framework](https://github.com/divio/diataxis-documentation-framework-1/blob/master/introduction.rst?utm_source=chatgpt.com)                                                                                                         | 技術文書の4分類                 |
| [Project Docs Guide](https://github.com/kiril4ik/project-docs-guide?utm_source=chatgpt.com)                                                                                                                                                                 | docsの分類方式の比較             |
| [AI Repo Structure](https://github.com/IgniteUI/ai-repo-structure/blob/main/AGENTS.md?utm_source=chatgpt.com)                                                                                                                                               | 複数AIツールを考慮したリポジトリ構成      |

## **10. 最終提言**

私の最終推奨

今回の目的に対しては、次の組み合わせが最も合理的だと考えます。

# **Hybrid Documentation Architecture**

推奨する文書管理アーキテクチャ

**① Governance Layer**

プロジェクト統治・開発規約・文書管理

**② Product & Specification Layer**

要求・仕様・アーキテクチャ・設計

**③ Development & Work Layer**

Feature・タスク・計画・Git・並列開発

**④ Quality & Operations Layer**

テスト・検証・リリース・運用

**⑤ AI Agent Layer**

AGENTS.md・専門エージェント・Skills・Hooks・AI統制

**⑥ Knowledge & Reference Layer**

技術資料・外部標準・用語・アーカイブ

特に重視したいのは、次の5点です。

1. 正式仕様とAIの作業用資料を分離する。
2. AIエージェントへの指示と正式な開発規約を分離する。
3. Feature単位で仕様・計画・タスク・検証結果を管理する。
4. ADRと文書IDで意思決定・依存関係・変更履歴を追跡する。
5. AIエージェントが独立して作業できるように、担当範囲と変更権限を明確にする。

**フォルダ構成の目的は、資料をきれいに整理することではありません。人間と複数のAIエージェントが、同じ正式仕様を参照し、互いに矛盾せず、並列で開発し、品質を検証できる開発基盤を作ることです。**

この観点から、単純な工程別フォルダ構成ではなく、今回提案したハイブリッド方式を採用することをおすすめします。