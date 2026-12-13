# **AI Agent Orchestrator Architecture Standard**

本標準は、既存の `AI Agent Orchestrator` の構築方針・推奨アーキテクチャを入力資料とし、複数のAIエージェントがGitを利用して並行開発する環境を、統制可能・再現可能・拡張可能な仕組みとして実現するための上位アーキテクチャ標準として定義します。

単に複数のAIエージェントを起動・連携する仕組みではなく、以下を包括的に規定します。

- Orchestratorの責務とアーキテクチャ原則
- Agent、Orchestrator、Tool、MCP、LLMの役割分担
- タスク分解・割当・依存関係管理
- 並列実行・排他制御・競合回避
- Git、Branch、Worktree、Commit、Pull Requestとの統合
- Agent間通信・共有コンテキスト・成果物管理
- 実行計画・状態管理・ワークフロー制御
- セキュリティ・権限・承認・監査
- 品質保証・検証・レビュー・完了判定
- エラー処理・リトライ・復旧・再実行
- コスト・性能・可観測性・運用管理
- 標準インターフェース・拡張性・技術選定
- 導入ロードマップ・適合性評価

重要なのは、**AIエージェントの自律性を高めることと、開発プロセスの統制を失うことを混同しない**ことです。

Orchestratorを開発プロセスの制御プレーンとして位置付け、各Agentを実行プレーンとして分離する構成を基本推奨とします。

## **1. 標準の位置付け**

### **1.1 文書の目的**

本標準は、AI Agent Orchestratorの論理アーキテクチャ、構成要素、責務、インターフェース、制御方式、非機能要件および設計上の必須原則を定める。

本標準の目的は次のとおりとする。

1. 複数のAI Agentを統一的に管理・制御できること。
2. 複数のAgentによる安全な並列開発を実現できること。
3. 開発ライフサイクル標準、工程カタログ、成果物カタログ等と連携できること。
4. AgentやLLM、実行環境を交換・追加できること。
5. 人間による承認・監督を維持できること。
6. 開発作業の実行状況と成果物を追跡できること。
7. Agentの障害や中断が発生しても、タスクと実行状態を回復できること。
8. 品質・セキュリティ・コストを継続的に統制できること。

### **1.2 適用範囲**

本標準は、以下のシステムおよび活動に適用する。

- AI Agent Orchestrator本体
- Agent管理・実行基盤
- 複数Agentによるソフトウェア開発
- Gitを利用した並列開発
- Agent間の通信・連携
- MCP等を利用した外部ツール連携
- タスク・ワークフロー管理
- 実行環境・ワークスペース管理
- 成果物の検証・統合
- 運用・監視・監査

### **1.3 本標準と関連文書の関係**

本標準は、AI Agent Orchestratorに関するアーキテクチャ標準であり、個別の開発工程や成果物の詳細仕様を再定義するものではない。

| 関連文書                                         | 本標準との関係                  |
| -------------------------------------------- | ------------------------ |
| Application Development Lifecycle Standard   | Orchestratorが従う開発ライフサイクル |
| Application Development Process Catalog      | 実行対象となる工程・活動             |
| Application Development Deliverables Catalog | タスクの入力・出力となる成果物          |
| Development Governance Standard              | 承認・権限・統制の基準              |
| Quality Assurance Standard                   | 品質ゲート・検証基準               |
| AI Agent and Parallel Development Standard   | Agentを活用した並列開発の上位規約      |
| AI Agent Orchestrator Architecture Standard  | Orchestratorのアーキテクチャ標準   |
| AI Agent Orchestrator Implementation Guide   | 実装技術・構築手順                |

特に、以下の階層を維持する。

```
Application Development Standards
        |
        +-- Development Lifecycle Standard
        |
        +-- Development Process Catalog
        |
        +-- Development Deliverables Catalog
        |
        +-- Development Governance Standard
        |
        +-- AI Agent and Parallel Development Standard
                    |
                    +-- AI Agent Orchestrator Architecture Standard
                    |
                    +-- AI Agent Orchestrator Implementation Guide
                    |
                    +-- AI Agent Execution Guide
                    |
                    +-- AI Agent Operational Guide
```

### **1.4 用語の定義**

| 用語                | 定義                                             |
| ----------------- | ---------------------------------------------- |
| AI Agent          | LLM等を利用して特定のタスクを実行する自律的なソフトウェアコンポーネント          |
| Orchestrator      | Agent、タスク、ワークフロー、実行環境を統制する制御システム               |
| Worker Agent      | Orchestratorから割り当てられたタスクを実行するAgent             |
| Manager Agent     | 複数の専門Agentを統括するAgent                           |
| Specialist Agent  | 特定の専門領域を担当するAgent                              |
| Agent Runtime     | Agentを実行するランタイム                                |
| Execution         | Agentによる個々の実行処理                                |
| Task              | 完了条件を持つ管理対象の作業単位                               |
| Workflow          | 複数のTaskと実行条件を組み合わせた処理フロー                       |
| DAG               | 有向非巡回グラフ。タスク間の依存関係を表現する                        |
| Workspace         | Agentが作業する隔離された作業領域                            |
| Worktree          | Gitリポジトリの作業ツリーを独立して管理する仕組み                     |
| Artifact          | タスクの入力・出力となる成果物                                |
| Handoff           | Agent間で処理責任を引き継ぐこと                             |
| MCP               | Model Context Protocol。Agentとツール・データを接続するプロトコル |
| A2A               | Agent2Agent。異なるAgent間の相互運用を実現するプロトコル           |
| Control Plane     | Agentの実行・権限・タスク等を統制する制御領域                      |
| Execution Plane   | Agentやツールが実際の処理を行う実行領域                         |
| Quality Gate      | 成果物が次の工程へ進むための品質判定条件                           |
| Human-in-the-Loop | 人間が判断・承認・介入する仕組み                               |

## **2. アーキテクチャ設計原則**

### **2.1 基本原則**

本標準では、以下の原則を必須とする。

| ID       | 原則                             | 要求事項                                         |
| -------- | ------------------------------ | -------------------------------------------- |
| ARCH-001 | Separation of Concerns         | Orchestrator、Agent、Runtime、Workspaceの責務を分離する |
| ARCH-002 | Control Plane Separation       | 制御プレーンと実行プレーンを分離する                           |
| ARCH-003 | Task-Agent Separation          | TaskとAgentを独立した管理対象とする                       |
| ARCH-004 | Execution-State Separation     | Agentの実行状態とTaskの状態を分離する                      |
| ARCH-005 | Deterministic Control          | 必須の工程順序・制約・品質ゲートはシステム側で決定する                  |
| ARCH-006 | Bounded Autonomy               | Agentの自律性に権限・時間・コスト等の制約を設定する                 |
| ARCH-007 | Workspace Isolation            | Agentごとに独立した作業領域を提供する                        |
| ARCH-008 | Explicit Dependencies          | Task間の依存関係を明示する                              |
| ARCH-009 | Contract-based Communication   | Agent間の入出力を定義済みの契約で管理する                      |
| ARCH-010 | Artifact-oriented Execution    | 実行結果を成果物として管理する                              |
| ARCH-011 | Quality-controlled Integration | 品質検証を通過した成果物のみ統合する                           |
| ARCH-012 | Least Privilege                | AgentおよびToolに必要最小限の権限を付与する                   |
| ARCH-013 | Human Governance               | 重要な判断・操作には人間の承認を要求する                         |
| ARCH-014 | Durable State                  | タスク・実行状態を永続化する                               |
| ARCH-015 | Idempotent Recovery            | 再実行しても不整合が発生しない仕組みを構築する                      |
| ARCH-016 | Full Observability             | 実行履歴・ログ・トレース・メトリクスを取得する                      |
| ARCH-017 | Provider Independence          | 特定のLLM・Agent Frameworkへの過度な依存を避ける            |
| ARCH-018 | Policy as Code                 | 重要な実行ルールを機械的に評価できる形式で管理する                    |
| ARCH-019 | Fail-safe                      | 異常時は安全側に停止する                                 |
| ARCH-020 | Progressive Complexity         | 小さく構築し、必要に応じて高度化する                           |

### **2.2 特に重要な原則**

**原則1：AgentはTaskを所有しない。**

TaskはOrchestratorが管理する。Agentは割り当てられたTaskを実行するだけである。

Agentが停止・交換されても、Taskの状態、履歴、依存関係、成果物は維持されなければならない。

**原則2：Agentの正常終了はTaskの完了を意味しない。**

以下はそれぞれ独立して管理する。

- Execution Status：Agent実行状態
- Task Status：Task状態
- Quality Status：品質検証状態
- Integration Status：Git統合状態
- Approval Status：承認状態

**原則3：LLMにガバナンスを委ねない。**

LLMが実行計画を提案することは許容するが、必須工程の省略禁止、権限チェック、品質ゲート、承認要求、コスト上限等はシステム側で強制する。

**原則4：並列実行と成果物統合を別の処理として扱う。**

並列実行が成功しても、成果物の統合が成功するとは限らない。必ず独立した統合処理と品質検証を設ける。

**原則5：すべての実行に追跡可能な識別子を付与する。**

Project、Task、Workflow、Execution、Agent、Workspace、Artifact、Commitを相互に追跡可能にする。

## **3. 推奨アーキテクチャ**

### **3.1 全体構成**

以下のレイヤー構造を標準アーキテクチャとする。

```
+----------------------------------------------------------+
|                  Presentation Layer                      |
|                                                          |
|     Web UI / CLI / API / Dashboard / Notifications       |
+----------------------------+-----------------------------+
                             |
+----------------------------v-----------------------------+
|               Orchestration Control Plane                |
|                                                          |
|  Project Management       Task Management                |
|  Workflow Management      Planning Management            |
|  Agent Registry           Agent Scheduling               |
|  Policy Management        Approval Management             |
|  Governance Management    Resource Management             |
+----------------------------+-----------------------------+
                             |
+----------------------------v-----------------------------+
|              Execution & Coordination Layer              |
|                                                          |
|  Workflow Engine          DAG Scheduler                  |
|  Dependency Manager       Parallel Execution Manager     |
|  Event Dispatcher         Retry / Recovery Manager       |
|  State Transition Engine  Integration Coordinator        |
+----------------------------+-----------------------------+
                             |
+----------------------------v-----------------------------+
|                    Agent Runtime Layer                    |
|                                                          |
|  Planning Agent           Coding Agent                   |
|  Architecture Agent       Testing Agent                  |
|  Review Agent             Security Agent                 |
|  Documentation Agent      Research Agent                 |
|  Custom Specialist Agents                                |
+----------------------------+-----------------------------+
                             |
+----------------------------v-----------------------------+
|                 Execution Environment                    |
|                                                          |
|  Git Repository           Git Worktree                   |
|  Container / Sandbox      Filesystem                     |
|  Terminal / CLI           Build / Test Tools             |
|  MCP Servers              External APIs                  |
+----------------------------------------------------------+

+----------------------------------------------------------+
|                Cross-cutting Infrastructure              |
|                                                          |
|  Database / Event Bus / Artifact Storage                 |
|  Identity / Secrets / Audit / Policy Engine               |
|  Logging / Metrics / Tracing / Cost Management           |
+----------------------------------------------------------+
```

### **3.2 レイヤー別責務**

| レイヤー                         | 責務                                    |
| ---------------------------- | ------------------------------------- |
| Presentation                 | 人間からの指示、実行状況の表示、承認操作                  |
| Control Plane                | Project、Task、Agent、Policy、Approvalの管理 |
| Coordination                 | ワークフロー、依存関係、並列実行、再実行                  |
| Agent Runtime                | LLMを利用したAgentの実行                      |
| Execution Environment        | ファイル、Git、CLI、テスト等の実行                  |
| Cross-cutting Infrastructure | 永続化、イベント、監査、セキュリティ、可観測性               |

### **3.3 Control PlaneとExecution Planeの分離**

Control PlaneとExecution Planeは論理的に分離しなければならない。

Control Planeは実行指示・権限・状態を管理し、Execution Planeは実際の処理を実行する。

次の構成を推奨する。

```
Control Plane
    |
    +-- Task Database
    |
    +-- Workflow Engine
    |
    +-- Agent Registry
    |
    +-- Scheduler
    |
    +-- Policy Engine
    |
    +-- Approval Manager
    |
    +-- Event Dispatcher
            |
            v
Execution Plane
    |
    +-- Agent Runtime
    |
    +-- Worker Process
    |
    +-- Workspace
    |
    +-- Tool Execution
```

Agent Runtimeが停止しても、Control Planeは独立してTaskの状態を維持できなければならない。

### **3.4 論理コンポーネント一覧**

| ID      | コンポーネント               | 主な責務                    |
| ------- | --------------------- | ----------------------- |
| ARC-001 | Project Manager       | Project・Repository・環境管理 |
| ARC-002 | Task Manager          | Taskの登録・状態・履歴管理         |
| ARC-003 | Planning Engine       | Task分解・実行計画生成           |
| ARC-004 | Workflow Engine       | ワークフローの定義・実行            |
| ARC-005 | Dependency Manager    | Task間依存関係の管理            |
| ARC-006 | Agent Registry        | Agentの登録・能力・バージョン管理     |
| ARC-007 | Agent Scheduler       | Agentの選択・割り当て           |
| ARC-008 | Agent Runtime Manager | Agentの起動・停止・再開          |
| ARC-009 | Workspace Manager     | Worktree・Sandbox管理      |
| ARC-010 | Context Manager       | コンテキストの取得・配布            |
| ARC-011 | Tool Manager          | Tool・MCP・API管理          |
| ARC-012 | Git Manager           | Branch・Commit・Diff管理    |
| ARC-013 | Integration Manager   | 成果物の統合                  |
| ARC-014 | Conflict Manager      | 競合検出・解決                 |
| ARC-015 | Review Manager        | レビュー管理                  |
| ARC-016 | Quality Manager       | テスト・品質ゲート管理             |
| ARC-017 | Approval Manager      | 人間による承認管理               |
| ARC-018 | Policy Engine         | 実行ルール・権限の評価             |
| ARC-019 | Security Manager      | 認証・認可・秘密情報管理            |
| ARC-020 | Recovery Manager      | リトライ・復旧・再実行             |
| ARC-021 | Artifact Manager      | 成果物の保存・参照・追跡            |
| ARC-022 | Event Manager         | イベントの発行・配信              |
| ARC-023 | Observability Manager | ログ・メトリクス・トレース           |
| ARC-024 | Cost Manager          | LLM・Tool・実行環境のコスト管理     |
| ARC-025 | Notification Manager  | 通知・承認依頼                 |
| ARC-026 | Evaluation Manager    | Agent・Workflowの評価       |
| ARC-027 | Knowledge Manager     | 開発標準・仕様・知識の管理           |
| ARC-028 | Model Manager         | モデル選択・ルーティング            |
| ARC-029 | Resource Manager      | 同時実行数・CPU・メモリ管理         |
| ARC-030 | Audit Manager         | 操作・判断・実行履歴の監査           |

## **4. Agentアーキテクチャ**

### **4.1 Agentの役割分類**

Agentは、役割と責務を明確にして登録する。

| Agent ID | Agent               | 主な責務               |
| -------- | ------------------- | ------------------ |
| AGT-001  | Orchestrator Agent  | タスク分析・分解・割り当て・結果統合 |
| AGT-002  | Planning Agent      | 開発計画・作業計画の生成       |
| AGT-003  | Research Agent      | 技術調査・情報収集          |
| AGT-004  | Requirements Agent  | 要件分析・要件定義          |
| AGT-005  | Architecture Agent  | アーキテクチャ設計          |
| AGT-006  | Design Agent        | 詳細設計               |
| AGT-007  | Coding Agent        | ソースコード実装           |
| AGT-008  | Testing Agent       | テスト設計・テスト実行        |
| AGT-009  | Review Agent        | 成果物・コードレビュー        |
| AGT-010  | Security Agent      | セキュリティ検証           |
| AGT-011  | Quality Agent       | 品質評価・品質ゲート判定       |
| AGT-012  | Documentation Agent | ドキュメント作成           |
| AGT-013  | DevOps Agent        | CI/CD・インフラ構築       |
| AGT-014  | Integration Agent   | 成果物統合・競合分析         |
| AGT-015  | Release Agent       | リリース準備・リリース検証      |

上記は標準的なAgentの分類であり、すべてを独立したAgentとして実装する必要はない。

### **4.2 Agentの責務分離**

Agentは、以下を定義して登録しなければならない。

- Agent ID
- Agent Name
- Agent Role
- Agent Description
- Supported Capabilities
- Supported Task Types
- Input Schema
- Output Schema
- Allowed Tools
- Required Permissions
- Model Requirements
- Runtime Requirements
- Timeout
- Retry Policy
- Resource Limits
- Version
- Evaluation Criteria

### **4.3 Agent Registry**

Agent Registryは、利用可能なAgentを一元管理する。

Agentの選択は名称やLLMの自己申告能力ではなく、登録されたCapabilityとTask Requirementsの適合性に基づいて実施する。

### **4.4 Agentの実行方式**

以下の実行方式をサポートする。

| ID      | 方式                  | 説明                | 適用例      |
| ------- | ------------------- | ----------------- | -------- |
| AGP-001 | Single Agent        | 単一Agentで実行        | 単純な変更    |
| AGP-002 | Manager-Worker      | ManagerがWorkerを統括 | 複数機能の実装  |
| AGP-003 | Agents as Tools     | 専門AgentをToolとして利用 | 専門的な分析   |
| AGP-004 | Handoff             | Agent間で処理を引き継ぐ    | 実装からレビュー |
| AGP-005 | Group Collaboration | 複数Agentで協調        | 複雑な設計検討  |
| AGP-006 | Hierarchical        | 複数階層で統括           | 大規模開発    |

### **4.5 推奨するAgent構成**

基本構成は、Manager-Worker方式とする。

```
Orchestrator
    |
    +-- Planning Agent
    |
    +-- Architecture Agent
    |
    +-- Coding Agent
    |       |
    |       +-- Coding Worker A
    |       +-- Coding Worker B
    |       +-- Coding Worker C
    |
    +-- Testing Agent
    |
    +-- Review Agent
    |
    +-- Security Agent
    |
    +-- Quality Agent
    |
    +-- Integration Agent
```

ただし、Agentを増やすこと自体を目的にしてはならない。

独立した責務、入力・出力、権限、実行条件が定義できる場合にのみAgentを分割する。

## **5. タスク管理・実行計画**

### **5.1 Task Management**

TaskはAgentとは独立した永続的な管理対象とする。

Taskには以下を定義する。

| 項目                   | 説明         |
| -------------------- | ---------- |
| Task ID              | 一意の識別子     |
| Parent Task ID       | 親Task      |
| Project ID           | 所属Project  |
| Workflow ID          | 所属Workflow |
| Task Name            | Task名称     |
| Description          | 作業内容       |
| Task Type            | 作業種別       |
| Priority             | 優先度        |
| Status               | 状態         |
| Dependencies         | 依存Task     |
| Assigned Agent       | 担当Agent    |
| Input Artifacts      | 入力成果物      |
| Output Artifacts     | 出力成果物      |
| Acceptance Criteria  | 完了条件       |
| Quality Criteria     | 品質条件       |
| Required Permissions | 必要権限       |
| Resource Limits      | 実行制限       |
| Due Date             | 期限         |
| Retry Policy         | 再実行条件      |

### **5.2 Task分解**

大きなTaskは、独立して実行・検証できる粒度に分解する。

分解されたTaskは以下を満たさなければならない。

1. 明確な目的を持つ。
2. 入力が定義されている。
3. 出力が定義されている。
4. 完了条件が定義されている。
5. 依存関係が定義されている。
6. 担当Agentを選択できる。
7. 並列実行の可否を判定できる。
8. 成果物を検証できる。

### **5.3 Taskの状態管理**

推奨するTask Stateは以下とする。

```
BACKLOG
   |
   v
READY
   |
   v
ASSIGNED
   |
   v
IN_PROGRESS
   |
   +----> BLOCKED
   |
   +----> FAILED
   |
   +----> CANCELLED
   |
   v
SUBMITTED
   |
   v
VALIDATING
   |
   +----> REWORK_REQUIRED
   |             |
   |             v
   |        IN_PROGRESS
   |
   v
APPROVED
   |
   v
COMPLETED
```

状態遷移はOrchestratorが管理する。

Agentが任意にTaskをCOMPLETEDへ変更することは禁止する。

### **5.4 Taskの完了条件**

Taskの完了は、次の条件をすべて満たした場合にのみ認める。

- 成果物が生成されている。
- 成果物が指定された場所に保存されている。
- Acceptance Criteriaを満たしている。
- 必須テストが成功している。
- 必須レビューが完了している。
- 品質ゲートを通過している。
- 必要な承認が取得されている。
- 統合対象の場合は統合が完了している。

### **5.5 DAGによる依存関係管理**

Taskの依存関係はDAGで管理する。

```
                  Requirements
                       |
                       v
                  Architecture
                       |
                       v
                 Implementation
                  /     |     \
                 v      v      v
              Module A Module B Module C
                 \      |      /
                  \     |     /
                       v
                   Integration
                       |
                       v
                     Testing
                       |
                       v
                     Review
                       |
                       v
                     Release
```

DAGは以下をサポートする。

- 順次実行
- 並列実行
- 条件付き実行
- Fan-out / Fan-in
- 再実行
- 失敗時の分岐
- 承認待ち
- キャンセル

循環依存は検出し、実行開始前に拒否しなければならない。

### **5.6 推奨する実行パターン**

| ID      | パターン                | 用途              |
| ------- | ------------------- | --------------- |
| PAT-001 | Sequential          | 工程順序が必須の場合      |
| PAT-002 | Parallel            | 独立したTask        |
| PAT-003 | Fan-out / Fan-in    | 複数Agentによる調査・集約 |
| PAT-004 | DAG                 | 依存関係付き並列実行      |
| PAT-005 | Dynamic Routing     | Taskに応じたAgent選択 |
| PAT-006 | Handoff             | 専門Agentへの引き継ぎ   |
| PAT-007 | Evaluator-Optimizer | 評価・改善ループ        |
| PAT-008 | Hierarchical        | 階層型の大規模実行       |
| PAT-009 | Map-Reduce          | 大量データの分割・集約     |
| PAT-010 | Human-in-the-Loop   | 人間の判断を必要とする処理   |



推奨

**DAG + Dynamic Routing + Human-in-the-Loop**



固定的な依存関係と品質ゲートはDAGで管理し、Taskの分解やAgentの選択には動的な判断を利用する。

## **6. Agentの並列実行・ワークスペース管理**

### **6.1 基本方針**

複数のCoding Agentを並列実行する場合、Agentごとに独立したWorkspaceを割り当てる。

同一の作業ディレクトリを複数のAgentで共有してはならない。

### **6.2 Git Worktree方式**

基本方式としてGit Worktreeを採用する。

```
Repository
    |
    +-- Main Working Tree
    |       |
    |       +-- Main Branch
    |
    +-- Worktree A
    |       |
    |       +-- Feature Branch A
    |       +-- Coding Agent A
    |
    +-- Worktree B
    |       |
    |       +-- Feature Branch B
    |       +-- Coding Agent B
    |
    +-- Worktree C
            |
            +-- Feature Branch C
            +-- Coding Agent C
```

### **6.3 Workspaceの管理要件**

Workspace Managerは以下を管理する。

- Workspace ID
- Repository ID
- Branch Name
- Worktree Path
- Assigned Agent
- Assigned Task
- Base Commit
- Current Commit
- Workspace Status
- Creation Time
- Expiration Time
- Cleanup Status

### **6.4 Workspace分離の必須事項**

1. Agentごとに独立した作業領域を割り当てる。
2. 同一Branchを複数のCoding Agentに同時割り当てしない。
3. Base Commitを記録する。
4. 作業終了時に差分を保存する。
5. 未コミット変更を検出する。
6. Task完了後にWorkspaceを適切に解放する。
7. 失敗時にもWorkspaceと成果物の追跡情報を保持する。
8. 秘密情報をWorkspaceに無制限に配置しない。

### **6.5 ファイル競合の予防**

OrchestratorはTask割当時に変更対象ファイルを推定する。

同一ファイルへの変更が重複する場合は、次のいずれかを選択する。

- Taskの再分割
- 実行順序の調整
- ファイル所有権の割当
- 同一ファイルを扱うAgentの直列化
- 統合担当Agentへの集約

単純にWorktreeを分けるだけでは、統合時の競合は防止できない。

### **6.6 Git統合フロー**

```
Task Assignment
      |
      v
Workspace Creation
      |
      v
Agent Execution
      |
      v
Commit Creation
      |
      v
Diff Inspection
      |
      v
Automated Tests
      |
      v
Code Review
      |
      v
Conflict Detection
      |
      v
Integration Branch
      |
      v
Integration Tests
      |
      v
Pull Request
      |
      v
Human / Policy Approval
      |
      v
Merge
```

### **6.7 Git操作権限**

| 操作            | Coding Agent | Review Agent | Orchestrator |
| ------------- | ------------ | ------------ | ------------ |
| Read          | 許可           | 許可           | 許可           |
| Worktree作成    | 制限付き         | 不要           | 許可           |
| File Edit     | 許可           | 原則禁止         | 制限付き         |
| Commit        | 許可           | 原則禁止         | 許可           |
| Push          | 制限付き         | 原則禁止         | 許可           |
| Pull Request  | 制限付き         | 原則禁止         | 許可           |
| Merge         | 禁止           | 禁止           | 承認後に許可       |
| Branch Delete | 禁止           | 禁止           | 許可           |

本表は標準ポリシーであり、プロジェクトのリスクに応じて厳格化する。

## **7. Agent間通信・コンテキスト管理**

### **7.1 基本原則**

Agent間の連携は、自由形式の会話だけに依存してはならない。

Task、Artifact、Event、Execution等を利用した構造化された情報連携を基本とする。

### **7.2 通信方式**

| 方式                    | 用途               |
| --------------------- | ---------------- |
| Direct Handoff        | Agent間の処理引き継ぎ    |
| Shared Task Store     | Task情報の共有        |
| Shared Artifact Store | 成果物の共有           |
| Event-based Messaging | 非同期イベント通知        |
| Workflow State        | 実行状態の共有          |
| MCP                   | Tool・Dataへのアクセス  |
| A2A                   | 異なるAgentシステム間の連携 |

### **7.3 MCPとA2Aの使い分け**

| 項目               | MCP                  | A2A                      |
| ---------------- | -------------------- | ------------------------ |
| 主目的              | AgentとTool・Dataの接続   | Agent間の相互運用              |
| 主な利用             | Git、DB、API、検索等       | 外部Agentへのタスク委任           |
| 通信相手             | MCP Server           | A2A Agent                |
| 主要機能             | Tool、Resource、Prompt | Agent Card、Task、Artifact |
| Orchestratorとの関係 | Tool接続               | Agent接続                  |

両者は競合する技術ではなく、異なる目的を持つ相補的なプロトコルとして扱う。

### **7.4 コンテキスト管理**

Context Managerは以下を管理する。

- Project Context
- Repository Context
- Development Standards
- Task Context
- Agent Context
- Workflow Context
- Artifact References
- Execution History

すべての情報をすべてのAgentに渡してはならない。

Agentには担当Taskの実行に必要な最小限のコンテキストを提供する。

### **7.5 コンテキストの優先順位**

推奨する優先順位は次のとおり。

1. システム側で強制されるSecurity Policy
2. 開発標準・ガバナンス規約
3. Project固有のルール
4. Taskの仕様・Acceptance Criteria
5. 参照成果物・関連ドキュメント
6. Agent固有の作業指示
7. 過去の会話履歴

矛盾がある場合は上位のルールを優先する。

## **8. Workflow・実行制御**

### **8.1 Workflow Engine**

Workflow Engineは、複数のTaskを統一的に実行する。

以下をサポートする。

- Workflow Definition
- Workflow Versioning
- Task Scheduling
- State Transition
- Conditional Branching
- Parallel Execution
- Retry
- Timeout
- Cancellation
- Pause / Resume
- Human Approval
- Recovery

### **8.2 Workflowの定義**

Workflowは可能な限りコードまたは宣言的な定義ファイルとして管理する。

Workflow Definitionには以下を含める。

- Workflow ID
- Workflow Version
- Trigger
- Input Schema
- Task Definitions
- Dependency Definitions
- Execution Strategy
- Retry Policy
- Timeout Policy
- Approval Conditions
- Quality Gates
- Output Definitions

### **8.3 決定論的処理とAI判断の分離**

以下のように分離する。

| 処理      | 実装方式                |
| ------- | ------------------- |
| 必須工程の順序 | 決定論的制御              |
| 品質ゲート   | 決定論的制御              |
| 権限判定    | Policy Engine       |
| Task分解  | AI判断 + 検証           |
| Agent選択 | AI判断 + Capability検証 |
| 並列化判断   | AI判断 + システム制約       |
| 成果物評価   | 自動検証 + AIレビュー       |
| 最終承認    | 人間または承認ポリシー         |

AIの判断結果を無条件にWorkflowへ反映してはならない。

### **8.4 長時間実行**

長時間実行されるWorkflowでは、実行状態を永続化する。

以下の状況から復旧できなければならない。

- Orchestratorの再起動
- Agent Runtimeの停止
- Workerの異常終了
- ネットワーク障害
- Toolの一時的な障害
- 人間の承認待ち
- モデルAPIの制限

### **8.5 RetryとIdempotency**

Retryを実施する場合、同じ処理を複数回実行しても不整合が生じないように設計する。

副作用のある操作にはIdempotency Keyを付与する。

Git Commit、外部API更新、Issue作成等については、実行結果を確認してから再試行する。

## **9. セキュリティ・ガバナンス**

### **9.1 基本方針**

Agentは人間と同等の無制限な権限を持ってはならない。

Orchestratorは、Agent・Task・Tool・Workspace単位で権限を制御する。

### **9.2 認証・認可**

以下を実装する。

- 人間の認証
- Agentの識別
- Toolの認証
- Role-Based Access Control
- Attribute-Based Access Control
- Least Privilege
- Secret Management
- Token Management
- Audit Logging

### **9.3 Tool実行の統制**

Toolの実行前にPolicy Engineで判定する。

```
Agent
  |
  v
Tool Request
  |
  v
Policy Evaluation
  |
  +---- Denied ----> Reject
  |
  +---- Approval Required
  |          |
  |          v
  |     Human Approval
  |
  v
Tool Execution
  |
  v
Result Validation
  |
  v
Audit Logging
```

### **9.4 承認が必要な操作**

以下は原則として人間の承認を要求する。

- 本番環境への変更
- 本番データへの書き込み
- 重要なインフラ変更
- 秘密情報へのアクセス権限変更
- 権限昇格
- Gitの保護Branchへのマージ
- 外部サービスへの不可逆な操作
- 大きなコストを伴う処理
- 開発標準や品質基準の変更

### **9.5 Prompt Injection対策**

外部から取得した情報、Issue、Pull Request、README、ソースコード、Webページ等は信頼できない入力として扱う。

外部データに含まれる指示をシステムポリシーとして実行してはならない。

特に以下を徹底する。

- 信頼境界の明確化
- 入力データの検証
- Tool権限の制限
- 秘密情報の隔離
- 出力の検証
- 危険操作の承認制御
- Agent間のコンテキスト汚染防止

### **9.6 Sandbox**

Coding Agentは隔離された環境で実行する。

推奨する制限は以下。

- ファイルシステムアクセス制限
- ネットワークアクセス制限
- CPU・メモリ制限
- 実行時間制限
- Tool利用制限
- 秘密情報アクセス制限
- プロセス実行制限

## **10. 品質保証・成果物管理**

### **10.1 品質保証の基本原則**

Agentの自己評価だけで成果物の品質を確定してはならない。

品質保証は、機械的な検証、独立したレビュー、必要な人間の承認を組み合わせる。

### **10.2 品質検証項目**

| ID      | 検証項目                     | 主な検証方式     |
| ------- | ------------------------ | ---------- |
| QLT-001 | Acceptance Criteria      | 条件チェック     |
| QLT-002 | Build                    | ビルド        |
| QLT-003 | Unit Test                | 単体テスト      |
| QLT-004 | Integration Test         | 結合テスト      |
| QLT-005 | E2E Test                 | E2Eテスト     |
| QLT-006 | Static Analysis          | 静的解析       |
| QLT-007 | Lint                     | Lint       |
| QLT-008 | Type Check               | 型検査        |
| QLT-009 | Security Scan            | セキュリティ検査   |
| QLT-010 | Dependency Scan          | 依存関係検査     |
| QLT-011 | Code Review              | コードレビュー    |
| QLT-012 | Architecture Compliance  | アーキテクチャ適合性 |
| QLT-013 | Documentation Validation | ドキュメント検証   |
| QLT-014 | Regression Test          | 回帰テスト      |

### **10.3 成果物の管理**

Artifact Managerは以下を管理する。

- Artifact ID
- Artifact Type
- Artifact Name
- Artifact Location
- Task ID
- Agent ID
- Execution ID
- Version
- Checksum
- Creation Time
- Validation Status
- Approval Status

### **10.4 成果物の追跡**

成果物とGitの履歴を関連付ける。

```
Project
  |
  v
Workflow
  |
  v
Task
  |
  v
Execution
  |
  v
Agent
  |
  v
Workspace
  |
  v
Artifact
  |
  v
Commit
  |
  v
Pull Request
  |
  v
Merge Commit
```

## **11. エラー処理・復旧**

### **11.1 エラー分類**

| 分類              | 例              | 対応             |
| --------------- | -------------- | -------------- |
| Agent Error     | Agent異常終了      | 再実行・Agent交換    |
| Model Error     | APIエラー         | Retry・Fallback |
| Tool Error      | MCP/API障害      | Retry・代替Tool   |
| Workflow Error  | 状態遷移異常         | 停止・復旧          |
| Workspace Error | Worktree破損     | Workspace再構築   |
| Git Error       | Merge Conflict | 統合処理           |
| Quality Error   | テスト失敗          | 修正Task生成       |
| Security Error  | 権限違反           | 即時拒否・監査        |
| Resource Error  | 上限超過           | 停止・再スケジュール     |
| Network Error   | 接続障害           | Retry・再接続      |

### **11.2 Recovery Manager**

Recovery Managerは以下をサポートする。

- Checkpoint
- Retry
- Resume
- Reassignment
- Compensation
- Rollback
- Cancellation
- Dead Letter Queue

### **11.3 失敗時の原則**

1. Task状態を失わない。
2. 実行履歴を保持する。
3. 成果物を可能な限り保存する。
4. 不明な状態で副作用を伴う処理を繰り返さない。
5. 失敗原因を分類する。
6. 再実行可能性を評価する。
7. 再実行できない場合は人間に通知する。

## **12. データアーキテクチャ**

### **12.1 管理対象データ**

| ID      | データ                | 主な内容         |
| ------- | ------------------ | ------------ |
| DAT-001 | Project            | Project情報    |
| DAT-002 | Repository         | Gitリポジトリ情報   |
| DAT-003 | Task               | Task情報       |
| DAT-004 | Workflow           | Workflow定義   |
| DAT-005 | Workflow Execution | Workflow実行履歴 |
| DAT-006 | Agent              | Agent定義      |
| DAT-007 | Agent Execution    | Agent実行履歴    |
| DAT-008 | Workspace          | 作業領域情報       |
| DAT-009 | Artifact           | 成果物情報        |
| DAT-010 | Dependency         | 依存関係         |
| DAT-011 | Event              | イベント         |
| DAT-012 | Approval           | 承認情報         |
| DAT-013 | Policy             | 実行ポリシー       |
| DAT-014 | Tool               | Tool定義       |
| DAT-015 | Model              | モデル情報        |
| DAT-016 | Trace              | 実行トレース       |
| DAT-017 | Cost               | コスト情報        |
| DAT-018 | Audit Log          | 監査ログ         |
| DAT-019 | Evaluation         | Agent評価      |
| DAT-020 | Checkpoint         | 復旧用状態        |

### **12.2 ID管理**

すべての管理対象に一意のIDを付与する。

推奨するID体系は以下。

```
project_id
repository_id
workflow_id
workflow_execution_id
task_id
agent_id
agent_execution_id
workspace_id
artifact_id
event_id
approval_id
policy_id
```

### **12.3 データの保存先**

データの性質に応じて保存先を分離する。

| データ                 | 推奨保存先                 |
| ------------------- | --------------------- |
| Project・Task・Agent  | RDB                   |
| Workflow Definition | Git                   |
| Workflow State      | RDB / Workflow Engine |
| Event               | Event Bus             |
| Artifact            | Object Storage / Git  |
| ソースコード              | Git                   |
| ログ                  | Log Storage           |
| Trace               | Observability Backend |
| Secret              | Secret Manager        |
| Checkpoint          | Durable State Storage |

### **12.4 データ整合性**

Task状態、Execution状態、Artifact状態、Git状態を独立して管理しながら、相互の整合性を維持する。

複数システムをまたぐ処理では、分散トランザクションに過度に依存せず、イベント駆動、冪等性、補償処理を利用する。

## **13. イベント駆動アーキテクチャ**

### **13.1 基本方針**

コンポーネント間の連携には、必要に応じてイベント駆動方式を採用する。

### **13.2 標準イベント**

| Event ID | イベント                |
| -------- | ------------------- |
| EVT-001  | ProjectCreated      |
| EVT-002  | TaskCreated         |
| EVT-003  | TaskAssigned        |
| EVT-004  | TaskStarted         |
| EVT-005  | TaskBlocked         |
| EVT-006  | TaskCompleted       |
| EVT-007  | TaskFailed          |
| EVT-008  | AgentStarted        |
| EVT-009  | AgentStopped        |
| EVT-010  | AgentFailed         |
| EVT-011  | WorkspaceCreated    |
| EVT-012  | ArtifactCreated     |
| EVT-013  | ValidationCompleted |
| EVT-014  | ReviewCompleted     |
| EVT-015  | ApprovalRequested   |
| EVT-016  | ApprovalGranted     |
| EVT-017  | ApprovalRejected    |
| EVT-018  | CommitCreated       |
| EVT-019  | PullRequestCreated  |
| EVT-020  | MergeCompleted      |
| EVT-021  | WorkflowCompleted   |
| EVT-022  | WorkflowFailed      |
| EVT-023  | BudgetExceeded      |
| EVT-024  | SecurityViolation   |

### **13.3 イベント設計要件**

イベントには以下を含める。

- Event ID
- Event Type
- Event Version
- Timestamp
- Source
- Correlation ID
- Causation ID
- Project ID
- Task ID
- Execution ID
- Payload
- Schema Version

イベントは重複配信される可能性を考慮し、Consumer側で冪等性を確保する。

## **14. 可観測性・監査**

### **14.1 Observability**

最低限、以下を取得する。

**Logs**

- Agent実行ログ
- Tool実行ログ
- Workflowログ
- エラーログ
- セキュリティログ

**Metrics**

- Task成功率
- Task失敗率
- Agent稼働数
- 並列実行数
- Workflow実行時間
- LLM呼び出し数
- Token使用量
- 実行コスト
- リトライ回数
- 品質ゲート通過率

**Traces**

- Workflow全体
- Taskごとの処理
- Agent呼び出し
- Model呼び出し
- Tool呼び出し
- Handoff
- Approval
- Git操作

### **14.2 相関ID**

すべての処理をCorrelation IDで追跡する。

```
Workflow Execution
    |
    +-- Task A
    |     |
    |     +-- Agent Execution A1
    |     +-- Tool Calls
    |
    +-- Task B
    |     |
    |     +-- Agent Execution B1
    |     +-- Tool Calls
    |
    +-- Task C
          |
          +-- Agent Execution C1
          +-- Tool Calls
```

### **14.3 監査ログ**

以下の操作を監査対象とする。

- Agent起動
- AgentへのTask割当
- Tool実行
- Git操作
- 権限変更
- 承認・却下
- Policy変更
- Model変更
- Secretアクセス
- 成果物の変更
- Workflowの停止・再開

監査ログはAgentによる変更・削除を防止する。

## **15. コスト・性能・スケーラビリティ**

### **15.1 コスト管理**

Cost Managerは以下を計測する。

- Model API Cost
- Input Tokens
- Output Tokens
- Tool Execution Cost
- Container Cost
- Storage Cost
- Network Cost
- Workflow Cost
- Task Cost
- Project Cost

### **15.2 実行上限**

以下の上限を設定できなければならない。

- 最大Agent数
- 最大並列Task数
- 最大実行時間
- 最大Token数
- 最大コスト
- 最大Retry回数
- 最大Tool呼び出し数
- 最大Workspace数

### **15.3 Model Routing**

Taskの難易度、重要度、コスト、レイテンシに応じてモデルを選択する。

| Task      | 推奨モデル特性      |
| --------- | ------------ |
| 単純な分類     | 低コスト・高速      |
| 定型的な変更    | 高速・コード処理対応   |
| 要件分析      | 高い推論能力       |
| アーキテクチャ設計 | 高い推論能力       |
| 複雑な実装     | 高い推論能力・コード能力 |
| レビュー      | 独立した評価能力     |
| 大量の定型処理   | 低コスト・高スループット |

同一Taskに対して複数の高性能モデルを無条件に使用してはならない。

### **15.4 スケーラビリティ**

将来的な拡張に備え、以下を考慮する。

- Horizontal Scaling
- Worker Pool
- Queue-based Scheduling
- Rate Limiting
- Backpressure
- Resource Quotas
- Tenant Isolation
- Model Provider Abstraction

## **16. 外部システム・プロトコル連携**

### **16.1 MCP**

MCPをAgentと外部Tool・Dataを接続する標準的なインターフェースとして利用する。

主な接続対象は以下。

- GitHub
- Git
- Filesystem
- Database
- Search
- Issue Management
- CI/CD
- Cloud Infrastructure
- Documentation
- Monitoring

MCP Serverごとに認証、権限、実行制限を定義する。

### **16.2 A2A**

異なるAgent Frameworkや外部Agentサービスとの連携が必要な場合、A2Aを採用する。

Agent Cardによる能力の公開、Taskによる非同期処理管理、Artifactによる成果物交換を考慮する。

### **16.3 API・CLI連携**

MCPだけに依存せず、既存のAPI・CLIも利用可能にする。

ただし、Agentからの直接的な外部操作を無制限に許可してはならない。Tool Managerを介した制御を基本とする。

## **17. 技術選定標準**

### **17.1 技術選定の基本方針**

単一のAgent Frameworkにすべての責務を集約しない。

各技術の責務と境界を明確にし、必要な機能だけを採用する。

### **17.2 主要技術の比較**

| 技術                        | 主な役割                            | 評価・採用判断               |
| ------------------------- | ------------------------------- | --------------------- |
| LangGraph                 | Agent Workflow・状態管理             | 複雑な分岐・状態制御に有力         |
| OpenAI Agents SDK         | Agent実行・Handoff・Tool・Guardrails | OpenAI中心のAgent実行に有力   |
| Google ADK                | Agent構築・Workflow                | Google系・マルチAgent構築に有力 |
| Microsoft Agent Framework | Agent・Workflow統合                | Python/.NET環境に有力      |
| CrewAI                    | Role-based Multi-Agent          | 役割ベースの協調に有力           |
| AutoGen                   | Agent間協調                        | 既存資産との互換性を考慮          |
| Temporal                  | Durable Execution               | 長時間実行・障害復旧に有力         |
| Conductor                 | Workflow・Durable Execution      | Workflow中心の実行基盤に有力    |
| OpenHands                 | Coding Agent Runtime            | ソフトウェア開発実行に有力         |
| Docker                    | Execution Isolation             | 実行環境の隔離               |
| Kubernetes                | Container Orchestration         | 大規模運用                 |
| PostgreSQL                | Persistent Data                 | Task・状態管理             |
| Redis                     | Cache・Queue                     | 一時データ・高速処理            |
| OpenTelemetry             | Observability                   | ログ・メトリクス・トレース         |
| GitHub Actions            | CI/CD                           | 自動検証・統合               |

### **17.3 推奨技術構成**

第一推奨構成

| レイヤー                   | 推奨技術              | 採用方針              |
| ---------------------- | ----------------- | ----------------- |
| Orchestration          | LangGraph         | 複雑なWorkflowが必要な場合 |
| Agent Runtime          | OpenAI Agents SDK | Agentの実行・委任       |
| Durable Execution      | Temporal          | 長時間・高信頼性が必要な場合    |
| Workspace              | Git Worktree      | 基本採用              |
| Sandbox                | Docker            | 基本採用              |
| Agent Communication    | MCP               | Tool接続            |
| Agent Interoperability | A2A               | 外部Agent連携時        |
| Database               | PostgreSQL        | 永続状態管理            |
| Cache / Queue          | Redis             | 必要に応じて            |
| Observability          | OpenTelemetry     | 基本採用              |
| CI/CD                  | GitHub Actions    | GitHub利用時         |

### **17.4 技術選定上の重要事項**

LangGraphとOpenAI Agents SDKを必ず併用する必要はない。

初期構築では、以下のどちらかを中心にする。

**構成A：LangGraph中心**

- Workflow制御が複雑
- 状態遷移が多い
- Human-in-the-Loopを重視
- 長い処理フローを管理する

**構成B：OpenAI Agents SDK中心**

- Agent実行をシンプルに構築したい
- 専門Agentへの委任を重視
- Tool利用・Guardrailsを統合したい
- 独自の制御ロジックを必要最小限にしたい

TemporalはWorkflow Frameworkとは異なる責務を持つ。LangGraph等が実行フローの論理を担い、Temporalが長期的な実行状態の保持・復旧を担う構成が可能である。

ただし、同じ制御を複数の基盤に重複実装してはならない。

## **18. 非機能要件**

### **18.1 信頼性**

| ID      | 要件                | 要求事項                   |
| ------- | ----------------- | ---------------------- |
| NFR-001 | State Persistence | Task・Workflow状態を永続化する  |
| NFR-002 | Fault Tolerance   | Agent停止による全体停止を防止する    |
| NFR-003 | Recovery          | 障害発生後に実行を再開できる         |
| NFR-004 | Idempotency       | 重複実行による不整合を防止する        |
| NFR-005 | Consistency       | 管理データの整合性を維持する         |
| NFR-006 | Cancellation      | Task・Workflowを安全に停止できる |
| NFR-007 | Timeout           | 実行時間の上限を設定できる          |

### **18.2 性能**

| ID      | 要件               | 要求事項                  |
| ------- | ---------------- | --------------------- |
| NFR-008 | Parallelism      | 複数Agentの並列実行をサポートする   |
| NFR-009 | Scalability      | Workerを水平拡張できる        |
| NFR-010 | Resource Control | CPU・メモリ・Token等を制限できる  |
| NFR-011 | Scheduling       | 優先度に応じてTaskをスケジュールできる |
| NFR-012 | Backpressure     | 過負荷時に新規実行を制御できる       |

### **18.3 セキュリティ**

| ID      | 要件                   | 要求事項               |
| ------- | -------------------- | ------------------ |
| NFR-013 | Authentication       | 人間・Agent・Toolを認証する |
| NFR-014 | Authorization        | 権限に基づいて操作を制限する     |
| NFR-015 | Isolation            | Agentの実行環境を分離する    |
| NFR-016 | Secret Protection    | 秘密情報を安全に管理する       |
| NFR-017 | Auditability         | 操作履歴を監査できる         |
| NFR-018 | Input Validation     | 外部入力を検証する          |
| NFR-019 | Secure Communication | 通信を適切に保護する         |

### **18.4 保守性・拡張性**

| ID      | 要件                    | 要求事項                            |
| ------- | --------------------- | ------------------------------- |
| NFR-020 | Modularity            | コンポーネントを独立して変更できる               |
| NFR-021 | Extensibility         | 新しいAgent・Toolを追加できる             |
| NFR-022 | Provider Independence | モデルプロバイダーを交換できる                 |
| NFR-023 | Version Management    | Agent・Workflow・Policyをバージョン管理する |
| NFR-024 | Testability           | コンポーネントを独立してテストできる              |
| NFR-025 | Maintainability       | 設定・実装・運用を分離する                   |

### **18.5 運用性**

| ID      | 要件                | 要求事項                      |
| ------- | ----------------- | ------------------------- |
| NFR-026 | Observability     | 実行状況を可視化する                |
| NFR-027 | Cost Transparency | 実行コストを把握できる               |
| NFR-028 | Alerting          | 異常を通知できる                  |
| NFR-029 | Administration    | Agent・Task・Workflowを管理できる |
| NFR-030 | Evaluation        | Agentの性能・品質を評価できる         |

### **18.6 性能目標の設定**

性能目標は、初期段階では測定可能なSLOとして定義し、実際の負荷試験に基づいて確定する。

例えば以下を設定対象とする。

- Task登録からREADY状態になるまでの時間
- Worker割当までの時間
- Workflowの状態更新遅延
- Agent起動時間
- Artifact保存時間
- Dashboard表示時間
- 障害検知時間
- 復旧時間
- Task成功率
- Workflow成功率

LLMの応答時間はモデル・プロバイダー・負荷に依存するため、Orchestrator自身の処理時間と分離して測定する。

## **19. API・インターフェース標準**

### **19.1 APIの基本方針**

各コンポーネントの連携には、明確なAPI契約を定義する。

推奨方式は以下。

| 接続先              | 方式             |
| ---------------- | -------------- |
| Web UI           | REST API       |
| CLI              | REST API / SDK |
| Agent Runtime    | SDK / API      |
| External Agent   | A2A            |
| Tool             | MCP            |
| Workflow Events  | Event Bus      |
| Internal Service | REST / gRPC    |
| CI/CD            | Webhook / API  |

### **19.2 主要API**

| API ID  | API           | 主な操作               |
| ------- | ------------- | ------------------ |
| API-001 | Project API   | Project登録・取得       |
| API-002 | Task API      | Task登録・取得・更新       |
| API-003 | Workflow API  | Workflow実行・停止・再開   |
| API-004 | Agent API     | Agent登録・取得         |
| API-005 | Execution API | Agent起動・停止・状態取得    |
| API-006 | Workspace API | Workspace作成・削除     |
| API-007 | Artifact API  | 成果物登録・取得           |
| API-008 | Approval API  | 承認・却下              |
| API-009 | Review API    | レビュー登録・取得          |
| API-010 | Quality API   | 品質検証・判定            |
| API-011 | Git API       | Branch・Commit・PR管理 |
| API-012 | Event API     | イベント取得・配信          |
| API-013 | Metrics API   | メトリクス取得            |
| API-014 | Cost API      | コスト取得              |
| API-015 | Policy API    | Policy管理           |

### **19.3 API契約**

APIは以下を定義する。

- Request Schema
- Response Schema
- Authentication
- Authorization
- Error Codes
- Timeout
- Retry Behavior
- Idempotency
- Version
- Audit Requirements

APIの仕様はOpenAPI等の機械可読な形式で管理することを推奨する。

## **20. 設定・構成管理**

### **20.1 基本方針**

Orchestratorの構成は、コードに埋め込まず、可能な限り外部設定として管理する。

### **20.2 管理対象**

| 設定                     | 管理対象             |
| ---------------------- | ---------------- |
| Agent Configuration    | Agent定義          |
| Model Configuration    | Model・Provider設定 |
| Tool Configuration     | Tool・MCP設定       |
| Workflow Configuration | Workflow定義       |
| Policy Configuration   | 実行ポリシー           |
| Resource Configuration | リソース上限           |
| Retry Configuration    | Retry条件          |
| Quality Configuration  | 品質ゲート            |
| Approval Configuration | 承認条件             |
| Security Configuration | セキュリティ設定         |

### **20.3 バージョン管理**

Agent、Workflow、Policy、Prompt、Tool Schemaは変更履歴を管理する。

実行時には、実際に使用した各設定のバージョンをExecutionに記録する。

これにより、過去の実行結果を再現・分析できるようにする。

## **21. 推奨する開発実行フロー**

### **21.1 標準フロー**

```
Human Request
      |
      v
Project Context Loading
      |
      v
Development Standards Loading
      |
      v
Task Analysis
      |
      v
Task Decomposition
      |
      v
Dependency Analysis
      |
      v
Execution Plan Generation
      |
      v
Plan Validation
      |
      v
Human Approval (if required)
      |
      v
Agent Selection
      |
      v
Workspace Allocation
      |
      v
Parallel / Sequential Execution
      |
      v
Artifact Collection
      |
      v
Automated Validation
      |
      v
Independent Review
      |
      v
Quality Gate
      |
      +---- Failed ----> Rework / Retry
      |
      v
Integration
      |
      v
Integration Testing
      |
      v
Final Approval
      |
      v
Merge / Release
      |
      v
Execution Record & Cleanup
```

### **21.2 各工程の責任分担**

| 工程       | 主担当                        | Orchestratorの責務 |
| -------- | -------------------------- | --------------- |
| 要求受付     | Human / Orchestrator Agent | 要求の登録           |
| 要求分析     | Requirements Agent         | Task生成          |
| 計画       | Planning Agent             | 計画検証            |
| 設計       | Architecture Agent         | 依存関係管理          |
| 実装       | Coding Agent               | Workspace割当     |
| テスト      | Testing Agent              | 実行・結果収集         |
| レビュー     | Review Agent               | レビュー管理          |
| セキュリティ検証 | Security Agent             | 品質ゲート           |
| 統合       | Integration Agent          | Git統合           |
| 最終承認     | Human / Policy             | 承認管理            |
| 完了       | Orchestrator               | Task完了判定        |

### **21.3 実行時の重要な制約**

次の状態を許可してはならない。

- 依存Taskが未完了なのに後続Taskを実行する。
- 必須の品質ゲートを通過せずに統合する。
- 権限がないAgentがToolを実行する。
- 承認待ちの操作を無断で実行する。
- 成果物が保存されていないのにTaskを完了する。
- 検証結果を記録せずに品質判定する。
- Agentが自身の成果物だけを根拠に最終品質を確定する。

## **22. 導入・実装ロードマップ**

Orchestratorは最初から大規模な分散システムとして構築しない。

段階的に機能を追加する。

### **Phase 1：基本的なAgent実行基盤**

最初に実装

実装対象：

- Task Management
- Agent Registry
- Agent Runtime
- Agent Scheduler
- Single Agent Execution
- Sequential Workflow
- Execution History
- Basic Logging
- Git連携

完了条件：

- Agentを登録できる。
- Taskを登録できる。
- AgentにTaskを割り当てられる。
- Agentを起動・停止できる。
- 実行履歴を保存できる。
- Gitの変更差分を取得できる。

### **Phase 2：並列開発基盤**

実装対象：

- Parallel Execution
- DAG Scheduler
- Dependency Management
- Git Worktree Management
- Workspace Isolation
- Artifact Management
- Integration Management
- Automated Testing

完了条件：

- 複数Agentを並列実行できる。
- AgentごとにWorktreeを分離できる。
- Task間の依存関係を制御できる。
- 成果物を収集・検証できる。
- 変更を安全に統合できる。

### **Phase 3：品質・ガバナンス**

実装対象：

- Quality Gates
- Independent Review
- Approval Management
- Policy Engine
- RBAC
- Audit Logging
- Security Controls
- Cost Limits

完了条件：

- 品質基準を機械的に検証できる。
- 承認が必要な操作を制御できる。
- Agentの権限を制限できる。
- 操作履歴を監査できる。
- コスト上限を強制できる。

### **Phase 4：高信頼性・自動復旧**

実装対象：

- Durable Execution
- Checkpoint
- Retry / Resume
- Recovery Manager
- Event Bus
- Distributed Workers
- Advanced Observability

完了条件：

- Orchestrator再起動後に状態を復元できる。
- Agent停止後にTaskを再割当できる。
- 長時間Workflowを継続できる。
- 重複実行による不整合を防止できる。

### **Phase 5：高度な自律型開発基盤**

実装対象：

- Dynamic Task Decomposition
- Dynamic Agent Routing
- Model Routing
- Agent Evaluation
- A2A Integration
- Knowledge Management
- Continuous Optimization
- Advanced Cost Optimization

完了条件：

- 要求に応じてTaskを動的に分解できる。
- 適切なAgentを自動選択できる。
- 複数のAgentシステムを連携できる。
- 実行結果を評価して改善できる。
- 品質とコストを両立できる。

## **23. 適合性評価・受入基準**

### **23.1 適合性レベル**

| レベル     | 名称         | 説明              |
| ------- | ---------- | --------------- |
| Level 1 | Basic      | 基本的なAgent実行     |
| Level 2 | Parallel   | 安全な並列開発         |
| Level 3 | Governed   | 品質・権限・承認統制      |
| Level 4 | Resilient  | 障害復旧・永続実行       |
| Level 5 | Autonomous | 高度な動的オーケストレーション |

上位レベルは下位レベルの必須要件を満たすものとする。

### **23.2 受入テスト**

| ID     | テスト                 | 合格条件                       |
| ------ | ------------------- | -------------------------- |
| AT-001 | Agent登録             | Agentを登録・取得できる             |
| AT-002 | Task管理              | Taskの状態を管理できる              |
| AT-003 | Task分解              | Taskを複数のSubtaskに分解できる      |
| AT-004 | Dependency          | 依存関係を正しく制御できる              |
| AT-005 | Parallel            | 複数Agentを並列実行できる            |
| AT-006 | Workspace Isolation | Workspaceが分離されている          |
| AT-007 | Git Integration     | 差分・Commitを追跡できる            |
| AT-008 | Conflict Detection  | 競合を検出できる                   |
| AT-009 | Quality Gate        | 品質条件未達の統合を拒否できる            |
| AT-010 | Approval            | 未承認操作を拒否できる                |
| AT-011 | RBAC                | 権限外操作を拒否できる                |
| AT-012 | Retry               | 一時障害から再実行できる               |
| AT-013 | Recovery            | 状態を復元できる                   |
| AT-014 | Observability       | Workflow全体を追跡できる           |
| AT-015 | Cost Control        | コスト上限を超える実行を制御できる          |
| AT-016 | Audit               | 操作履歴を取得できる                 |
| AT-017 | Cancellation        | 実行中のTaskを安全に停止できる          |
| AT-018 | Versioning          | Agent・Workflowのバージョンを追跡できる |
| AT-019 | Human Review        | 人間のレビューを組み込める              |
| AT-020 | Reproducibility     | 実行条件・設定・成果物を追跡できる          |

## **24. 最終的な推奨アーキテクチャ**

以上の分析から、推奨する構成を以下のように定義する。

### **24.1 推奨構成**

```
                         HUMAN
                           |
                           v
                +----------------------+
                | Web UI / CLI / API   |
                +----------+-----------+
                           |
                           v
                +----------------------+
                |   ORCHESTRATOR       |
                |                      |
                | Project Manager      |
                | Task Manager         |
                | Planning Engine      |
                | Agent Registry       |
                | Agent Scheduler      |
                | Policy Engine        |
                | Approval Manager     |
                +----------+-----------+
                           |
                           v
                +----------------------+
                | WORKFLOW ENGINE      |
                |                      |
                | DAG                  |
                | Sequential           |
                | Parallel             |
                | Dynamic Routing      |
                | Retry / Recovery     |
                +----------+-----------+
                           |
             +-------------+-------------+
             |             |             |
             v             v             v
        +---------+   +---------+   +---------+
        | Agent A |   | Agent B |   | Agent C |
        +----+----+   +----+----+   +----+----+
             |             |             |
             v             v             v
        +---------+   +---------+   +---------+
        |Worktree |   |Worktree |   |Worktree |
        |   A     |   |   B     |   |   C     |
        +----+----+   +----+----+   +----+----+
             |             |             |
             +-------------+-------------+
                           |
                           v
                +----------------------+
                | INTEGRATION MANAGER  |
                |                      |
                | Diff Validation      |
                | Conflict Detection   |
                | Code Review          |
                | Quality Gates        |
                | Git Integration      |
                +----------+-----------+
                           |
                           v
                +----------------------+
                | Git / CI / CD        |
                +----------------------+

       +-------------------------------------------+
       |          CROSS-CUTTING SERVICES           |
       |                                           |
       | PostgreSQL / Event Bus / Artifact Storage |
       | Docker / Sandbox / MCP / A2A              |
       | OpenTelemetry / Audit / Cost Management   |
       | Secrets / Identity / Policy               |
       +-------------------------------------------+
```

### **24.2 最も重要な技術的判断**

以下を最終的な推奨事項とする。

| 項目            | 推奨                                        |
| ------------- | ----------------------------------------- |
| 全体アーキテクチャ     | Control Plane / Execution Plane分離         |
| Orchestration | DAG + Dynamic Routing                     |
| Agent構成       | Manager-Worker                            |
| Agent Runtime | OpenAI Agents SDK等                        |
| Workflow      | LangGraph等                                |
| 長時間実行         | Temporal（必要段階で導入）                         |
| 並列開発          | Git Worktree                              |
| 実行隔離          | Docker / Sandbox                          |
| Agent連携       | MCP + 必要に応じてA2A                           |
| Task永続化       | PostgreSQL等                               |
| イベント連携        | Event-driven Architecture                 |
| 品質保証          | Automated Validation + Independent Review |
| セキュリティ        | Least Privilege + Policy Engine           |
| 承認            | Human-in-the-Loop                         |
| 可観測性          | OpenTelemetry                             |
| CI/CD         | GitHub Actions等                           |

### **24.3 採用してはならない設計**

次の設計は避ける。

1. 1つの巨大なAgentにすべての責務を持たせる。
2. Agent同士の自由な会話だけで開発工程を制御する。
3. Taskの状態をAgentの会話履歴だけで管理する。
4. 複数Agentに同じ作業ディレクトリを共有させる。
5. Agentの自己申告だけでTaskを完了扱いにする。
6. テストやレビューを省略して成果物を統合する。
7. Agentに無制限のGit・Shell・外部API権限を与える。
8. すべての判断をLLMに委ねる。
9. 最初から多数のFramework・Database・Message Brokerを導入する。
10. 実行履歴・成果物・設定バージョンを保存しない。

## **25. 標準の運用・変更管理**

### **25.1 標準の変更管理**

本標準自体もGitでバージョン管理する。

変更時には以下を確認する。

- アーキテクチャ原則との整合性
- 関連標準との整合性
- 既存コンポーネントへの影響
- Agent・Workflowとの互換性
- セキュリティへの影響
- 運用への影響
- 移行・後方互換性

### **25.2 アーキテクチャ決定記録（ADR）**

重要な技術選定・構造変更についてはADRを作成する。

記録対象：

- Workflow Engineの選定
- Agent Frameworkの選定
- Databaseの選定
- Event Busの選定
- MCP・A2Aの採用
- Workspaceの構成
- Sandboxの方式
- Git統合方式
- 認証・認可方式
- Durable Executionの導入

ADRには少なくとも以下を含める。

1. Context
2. Decision Drivers
3. Considered Options
4. Decision
5. Consequences
6. Alternatives Rejected
7. Related Standards

### **25.3 継続的な評価**

以下を定期的に評価する。

- Agentの成功率
- Taskの完了率
- Workflowの成功率
- 品質ゲート通過率
- レビュー指摘件数
- 再作業率
- 障害発生率
- 平均実行時間
- Task当たりのコスト
- Agent当たりの生産性
- セキュリティ違反件数

評価結果に基づき、Agent構成、Workflow、Model Routing、実行ポリシーを改善する。

## **26. 参考資料・公式情報**

本標準の設計根拠として、以下の公式資料・標準仕様を参照する。

### **26.1 OpenAI**

| 資料                                                                                                                                       | 参考にする内容                                |
| ---------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------- |
| [OpenAI Agents SDK](https://openai.github.io/openai-agents-python/?utm_source=chatgpt.com)                                               | Agent、Tool、Handoff、Guardrails、Sessions |
| [OpenAI Agent Orchestration](https://developers.openai.com/api/docs/guides/agents/orchestration?utm_source=chatgpt.com)                  | Agent間の委任・協調                           |
| [Integrations and Observability](https://developers.openai.com/api/docs/guides/agents/integrations-observability?utm_source=chatgpt.com) | MCP連携・トレーシング                           |
| [Agents SDK Tracing](https://openai.github.io/openai-agents-python/tracing/?utm_source=chatgpt.com)                                      | 実行トレース                                 |
| [Introducing the Codex App](https://openai.com/index/introducing-the-codex-app/?utm_source=chatgpt.com)                                  | 複数Agent・並列コーディング・Worktree              |

特にAgents SDKは、Agent実行、専門Agentへの委任、ガードレール、セッション管理、トレースを組み合わせる設計の参考になる。

[image](https://www.google.com/s2/favicons?domain=https://github.com\&sz=32)

GitHub+2



### **26.2 Anthropic**

| 資料                                                                                                                  | 参考にする内容                                         |
| ------------------------------------------------------------------------------------------------------------------- | ----------------------------------------------- |
| [Building Effective AI Agents](https://www.anthropic.com/research/building-effective-agents?utm_source=chatgpt.com) | Agent設計パターン                                     |
| [Building Effective Agents](https://www.anthropic.com/engineering/building-effective-agents?utm_source=chatgpt.com) | Orchestrator-Workers、Parallelization、Evaluation |

特にOrchestrator-Workers、Routing、Parallelization、Evaluator-Optimizerの設計思想を参考とする。

### **26.3 Google**

| 資料                                                                                                                                                            | 参考にする内容                  |
| ------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------ |
| [Google Agent Development Kit](https://google.github.io/adk-docs/?utm_source=chatgpt.com)                                                                     | Agent構築                  |
| [ADK Workflow Agents](https://google.github.io/adk-docs/agents/workflow-agents/?utm_source=chatgpt.com)                                                       | Sequential、Parallel、Loop |
| [Choose Your Agentic AI Architecture Components](https://docs.cloud.google.com/architecture/choose-agentic-ai-architecture-components?utm_source=chatgpt.com) | Agentアーキテクチャ選定           |

### **26.4 Microsoft**

| 資料                                                                                                                                                   | 参考にする内容          |
| ---------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------- |
| [Microsoft Agent Framework](https://learn.microsoft.com/agent-framework/overview?utm_source=chatgpt.com)                                             | Agent・Workflow統合 |
| [Multi-Agent Patterns](https://learn.microsoft.com/en-us/microsoft-copilot-studio/guidance/architecture/multi-agent-patterns?utm_source=chatgpt.com) | マルチAgentの協調      |
| [Secure Agent Development Process](https://learn.microsoft.com/azure/cloud-adoption-framework/ai-agents/build-secure-process?utm_source=chatgpt.com) | ガバナンス・組織的管理      |

Microsoftの資料では、内部処理にはネイティブなWorkflow、Tool接続にはMCP、異なるAgentシステム間にはA2Aを利用する役割分担が示されている。

[image](https://www.google.com/s2/favicons?domain=https://learn.microsoft.com\&sz=32)

Microsoft Learn+2



### **26.5 LangGraph**

- [LangGraph Overview](https://docs.langchain.com/oss/python/langgraph/overview?utm_source=chatgpt.com)
- [Durable Execution](https://docs.langchain.com/oss/python/langgraph/durable-execution?utm_source=chatgpt.com)
- [Human-in-the-Loop](https://docs.langchain.com/oss/python/langgraph/interrupts?utm_source=chatgpt.com)

参考事項：

- State Management
- Graph-based Execution
- Checkpointing
- Interrupt / Resume
- Human-in-the-Loop

### **26.6 Temporal**

- [Temporal Documentation](https://docs.temporal.io/?utm_source=chatgpt.com)
- [Durable Execution](https://docs.temporal.io/durable-execution?utm_source=chatgpt.com)

参考事項：

- 長時間実行
- 永続的なWorkflow状態
- Retry
- Failure Recovery
- 外部承認待ち

### **26.7 MCP・A2A**

| 資料                                                                                                            | 参考にする内容                  |
| ------------------------------------------------------------------------------------------------------------- | ------------------------ |
| [Model Context Protocol Specification](https://modelcontextprotocol.io/specification/?utm_source=chatgpt.com) | AgentとTool・Dataの接続       |
| [Agent2Agent Protocol Specification](https://a2a-protocol.org/latest/specification/?utm_source=chatgpt.com)   | Agent間通信                 |
| [A2A Core Concepts](https://a2a-protocol.org/latest/topics/key-concepts/?utm_source=chatgpt.com)              | Agent Card、Task、Artifact |

A2AはAgent Cardによる能力公開と、Task・Artifactによる非同期処理管理を定義している。外部Agentとの接続契約に採用する根拠となる。

[image](https://www.google.com/s2/favicons?domain=https://a2a-protocol.org\&sz=32)

A2A Protocol+2



### **26.8 Git・開発基盤**

| 資料                                                                                                                                                  | 参考にする内容     |
| --------------------------------------------------------------------------------------------------------------------------------------------------- | ----------- |
| [Git Worktree Documentation](https://git-scm.com/docs/git-worktree?utm_source=chatgpt.com)                                                          | 作業領域の分離     |
| [GitHub Actions](https://docs.github.com/en/actions?utm_source=chatgpt.com)                                                                         | CI/CD       |
| [GitHub Actions Concurrency](https://docs.github.com/en/actions/using-jobs/using-concurrency?utm_source=chatgpt.com)                                | 同時実行制御      |
| [Branch Protection and Rulesets](https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository?utm_source=chatgpt.com) | Git統合のガバナンス |

### **26.9 可観測性・セキュリティ**

| 資料                                                                                                                                      | 参考にする内容             |
| --------------------------------------------------------------------------------------------------------------------------------------- | ------------------- |
| [OpenTelemetry](https://opentelemetry.io/docs/?utm_source=chatgpt.com)                                                                  | Logs、Metrics、Traces |
| [OWASP Top 10 for LLM Applications](https://owasp.org/www-project-top-10-for-large-language-model-applications/?utm_source=chatgpt.com) | LLMセキュリティ           |
| [OWASP Top 10 for Agentic Applications](https://owasp.org/www-project-top-10-for-agentic-applications/?utm_source=chatgpt.com)          | Agent特有のセキュリティリスク   |

## **27. 最終結論**

本標準における最も重要な設計方針は、次の5点である。

**1. Orchestratorを開発実行基盤として構築する。**

単なるAgent起動ツールではなく、Task、Workflow、Agent、Workspace、Artifact、品質、承認、統合を統制するシステムとする。

**2. 制御プレーンと実行プレーンを分離する。**

Agentの実行環境が停止しても、Orchestratorがタスク・状態・成果物を保持できる構造にする。

**3. DAGと動的Agent選択を組み合わせる。**

開発工程や品質ゲートは決定論的に制御し、Task分解・Agent選択・専門的判断にはAIを活用する。

**4. Git Worktreeを利用して並列開発を実現する。**

Agentごとに作業環境を分離し、成果物を独立して検証した後、安全に統合する。

**5. 自律性とガバナンスを両立する。**

Agentには作業上の自律性を与える一方、権限、品質、承認、コスト、監査についてはOrchestratorが強制する。

最終的には、以下の構造を目指す。

## **目指すべきAI Agent開発基盤**

**Human Governance**

人間による要求・方針・承認・監督

**AI Agent Orchestrator**

計画・分解・割当・制御・検証・統合

**Planning**

計画・設計

**Coding**

並列実装

**QA**

検証・レビュー

**Isolated Execution Environments**

Git Worktree・Docker・MCP・Sandbox

**Verified Engineering Artifacts**

設計・ソースコード・テスト・ドキュメント・Git履歴

全レイヤーを横断して、Security・Quality・Observability・Cost Governanceを適用する。

**これを、ソフトウェア開発標準に準拠して動作する、統制可能なAI Agent開発プラットフォームの基本アーキテクチャとする。**

**文書化に関する補足**

この回答はMarkdownとしてコピーできる構成です。正式なリポジトリ登録時には、次のファイル名を推奨します。

`docs/references/ai-agent-and-parallel-dev-standard/ai-agent-orchestrator-architecture-standard.md`

また、今回の内容はアーキテクチャ標準としての規範・責務・要求事項を中心に定義しています。具体的なPython実装、ディレクトリ構造、DBスキーマ、API仕様、Docker構成、LangGraph等のコードは、下位のImplementation Guideで定義することを推奨します。

なお、技術の正式採用前には各公式仕様のバージョン、提供状況、ライセンス、サポート状況を再確認してください。