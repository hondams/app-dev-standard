# **AI Agent Orchestrator の構築方針・推奨アーキテクチャ**

AI Agent Orchestrator（AIエージェント・オーケストレーター）を構築するのであれば、単に複数のAIエージェントを同時に起動する仕組みではなく、**複数のAIエージェントを統制し、タスクを分解・割り当て・並列実行・検証・統合するための開発実行基盤**として設計することを推奨します。

特に、Gitを中心に複数の生成AIエージェントでソフトウェアを並行開発する場合、次の7つが重要になります。

1. **Orchestration**：エージェントの実行順序・依存関係・並列性の制御
2. **Task Management**：タスクの分解、割り当て、状態管理
3. **Agent Management**：エージェントの役割、能力、実行環境の管理
4. **Workspace Isolation**：Git Worktree等による作業領域の分離
5. **Quality Assurance**：成果物のレビュー、テスト、品質ゲート
6. **Integration**：変更の統合、競合解決、マージ管理
7. **Governance & Observability**：権限、承認、監査、コスト、実行状況の可視化

重要なのは、AIに自由に開発させることではありません。

**人間が定めた開発標準・工程・品質基準に従って、AIエージェントが自律的に作業を進められる仕組みを作ること**です。

以下では、公式ドキュメント、公式発表、主要なオープンソースプロジェクトなどを調査対象にし、技術選定とアーキテクチャを整理します。

## **1. 公式情報から見える主要な設計思想**

今回の調査で特に重要なのは、OpenAI、Anthropic、Googleなどが、エージェントの協調方式を一つに統一していないことです。

用途に応じて、決定論的なワークフローと、LLMによる動的な判断を組み合わせる方向が重要です。

### **1-1. OpenAI：Agents SDK・Multi-Agent**

[Chatte mit den besten KI-Modellen der Welt.](https://images.openai.com/static-rsc-4/5WMgkKYZPRc8FKemY4U2q-9SgbBfKC6LnjgRJhp12FkyjqYQq4WTU8kliZxAQUobXMJLDXGnT0xo0D9bj1RUhAZeS-AFAyZmL4-OKw_eCN2bGTcubYYvlMYXbichcH6tDbjOAkp088W09tpvel4Hvv9kgFV3iKobqn5tdJksZZU?purpose=inline)

**OpenAI Agents SDK**

エージェント、ハンドオフ、ツール、ガードレール、セッション、トレーシングを組み合わせるためのフレームワークです。

公式資料：[Agents SDK](https://openai.github.io/openai-agents-python/?utm_source=chatgpt.com) / [Orchestration and handoffs](https://developers.openai.com/api/docs/guides/agents/orchestration?site_locale=en\&utm_source=chatgpt.com)

特に参考になるのは、次の2方式です。

| 方式              | 動作                   | 適した用途       |
| --------------- | -------------------- | ----------- |
| Agents as Tools | Managerが専門Agentを呼び出す | 成果物を統合する    |
| Handoffs        | 処理の担当を別Agentに移す      | 専門家に処理を引き継ぐ |

さらに、2026年の公式資料では、Multi-agent機能も紹介されています。ルートエージェントがサブエージェントに並列作業を委任し、その結果を統合する方式です。提供対象モデルやベータ条件には注意が必要です。

[image](https://www.google.com/s2/favicons?domain=https://developers.openai.com\&sz=32)

OpenAI API+1



**設計への示唆：**

- Orchestratorが最終的なタスク管理権限を持つ。
- 専門Agentは独立した役割と責任を持つ。
- Agent間の連携方式をタスクごとに選択する。
- 実行履歴、ツール利用、承認、エラーを追跡する。

### **1-2. Anthropic：Orchestrator-Workers**

[Logo Anthropic – Logos PNG](https://images.openai.com/static-rsc-4/3J2P6R10bAtwn--wFbQs2ZYhjXL1tAL8xMv2PSI17u7YJ5W3w8hJlqn6G-QMv5laU0lWr49unOPa55OQIH7dn8K8Uej39bGVOWTJnYnFCAvRi0TO7EV4ww2eurqVOYncsfDUFQvKXGP_DM5y4hmD51rLnFT0YxuXoKXk0eeWuA0?purpose=inline)

**Anthropic**

公式研究「Building Effective AI Agents」で、複数のエージェントを協調させる代表的なパターンを解説しています。

[公式研究・設計パターン](https://www.anthropic.com/research/building-effective-agents?guides=image-generation-social-good\&utm_source=chatgpt.com)

特に重要なのが Orchestrator-Workers です。

**Orchestrator Agent**

タスク分析・分解・割り当て・統合

動的なタスク分解と委任

**Worker A**

独立実行

**Worker B**

独立実行

**Worker C**

独立実行

結果を集約・検証

**統合された成果物**

これは、ソフトウェア開発との相性が非常に良い設計です。

例えば、要件変更を受けたOrchestratorがコードベースを分析し、変更対象の機能やファイルに応じて、設計・実装・テスト・レビューを担当するWorkerを動的に決定します。

Anthropicは、これとは別に以下も説明しています。

- Prompt Chaining：段階的な処理
- Routing：適切な専門Agentへの振り分け
- Parallelization：独立タスクの並列処理
- Orchestrator-Workers：動的なタスク分解
- Evaluator-Optimizer：評価と改善の反復

[image](https://www.google.com/s2/favicons?domain=https://www.anthropic.com\&sz=32)

anthropic.com+1

**設計への示唆：** 固定的なAgent構成だけでなく、タスク内容に応じて必要なWorkerを生成・選択できるようにすることが重要です。

### **1-3. Google：Agent Development Kit（ADK）**

[Spain’s CaixaBank partners Google Cloud to drive digitalisation](https://images.openai.com/static-rsc-4/0zPM0jKMDAUUgrocNQVKdPhj1Ua2atgQ5AghbZVejV9e1SuHshSXw88P3cZk--7F7GOl_izaOR_W8vX8XRx2M6Hh6FNciREXQrqj8zcnbF2r9BBtyjR_DRxo-IbXWBWgGAvPhDPbb0Zzto6IZ79rzKBtxM7fZPf1TDzOvaA16Yk?purpose=inline)

**Google Agent Development Kit**

マルチエージェントの構築とワークフロー制御に参考になるフレームワークです。

[公式ワークフロー資料](https://adk-labs.github.io/adk-docs/agents/workflow-agents/?utm_source=chatgpt.com)

重要な考え方は、決定論的な処理フローと動的なエージェント処理を分離することです。

| 実行方式        | 役割             |
| ----------- | -------------- |
| Sequential  | 順番に実行          |
| Parallel    | 複数Agentを並列実行   |
| Loop        | 条件を満たすまで繰り返す   |
| Graph-based | 複雑な依存関係をグラフで管理 |
| Dynamic     | 状況に応じて処理経路を決定  |

なお、Google ADKの旧来のWorkflow Agentsは、現行ドキュメントでグラフベースや動的ワークフローへの移行が案内されています。古い記事をそのまま設計根拠にしないことが重要です。

[image](https://www.google.com/s2/favicons?domain=https://adk-labs.github.io\&sz=32)

Agent Development Kit (ADK)+1



**設計への示唆：** 工程の順序・必須条件・完了判定はコードで管理し、タスクの分解や担当選択などの柔軟な判断をAIに任せる構成が適しています。

### **1-4. OpenAI Codex：並列コーディングの実践例**

[🚨 AI News | TestingCatalog (@testingcatalog) on X](https://images.openai.com/static-rsc-4/c2zFI940OGngXaTnP1M7m6IHV93bVtdY17cAdejdSNVKKbzcrDy5_bmfQ2hOXi9wp43Oct70G6OHP85-a7OOl7zS1YkaD8ngKTccu1E52NYeZqiEewTXKHh6vl4NwwfW9JHOkRFYlvKN9N1lR5rHdZsOSuFRPwez6B7yJX1pAnI?purpose=inline)

**OpenAI Codex**

複数エージェントを並列実行する開発環境として参考になります。

[Codex app 公式発表](https://openai.com/index/introducing-the-codex-app/?utm_source=chatgpt.com)

公式発表で注目すべき点は次のとおりです。

- 複数Agentを別々のスレッドで実行する。
- 同一リポジトリに対してGit Worktreeを利用する。
- Agentごとの変更差分を確認できる。
- 作業中のAgentと人間の作業を分離できる。

これは、今回目指すGitベースの並列開発基盤における重要な参考モデルです。

[image](https://www.google.com/s2/favicons?domain=https://openai.com\&sz=32)

OpenAI



## **2. AI Agent Orchestratorの技術候補**

単一のフレームワークですべてを実現する必要はありません。役割ごとに技術を組み合わせることを推奨します。

### **2-1. フレームワーク比較**

2026年12月時点の公式ドキュメントを中心とした比較。機能の成熟度や提供形態は導入時に再確認してください。

| 技術                        | 主な特徴                                    | 評価・適用先          |
| ------------------------- | --------------------------------------- | --------------- |
| LangGraph                 | 状態管理、グラフ制御、永続化、Human-in-the-Loop        | 複雑な制御フロー        |
| OpenAI Agents SDK         | Agent、Tools、Handoffs、Guardrails、Tracing | Agent実行基盤       |
| Google ADK                | Sequential、Parallel、Graph、Dynamic       | ワークフローとマルチAgent |
| Microsoft AutoGen         | Group Chat、Selector、Swarm、GraphFlow     | Agent間の協調       |
| Microsoft Agent Framework | AgentとWorkflowの統合                       | Microsoft系環境    |
| CrewAI                    | Crews、Flows、状態管理                        | 役割ベースのチーム       |
| Semantic Kernel           | Sequential、Concurrent、Handoff等          | .NET・企業システム     |
| Temporal                  | 長時間処理、再試行、障害復旧                          | 信頼性の高い実行制御      |
| OpenHands                 | コーディングAgent、実行環境、Agent Server           | ソフトウェア開発の実行基盤   |

各技術の公式資料：

- LangGraph：[Overview](https://github.com/langchain-ai/docs/blob/main/src/oss/langgraph/overview.mdx?utm_source=chatgpt.com)、[Human-in-the-Loop](https://github.com/langchain-ai/docs/blob/main/src/oss/langgraph/interrupts.mdx?utm_source=chatgpt.com)
- AutoGen：[AgentChat](https://microsoft.github.io/autogen/stable/user-guide/agentchat-user-guide/index.html?utm_source=chatgpt.com)、[Selector Group Chat](https://microsoft.github.io/autogen/stable/user-guide/agentchat-user-guide/selector-group-chat.html?utm_source=chatgpt.com)
- Microsoft：[Semantic Kernel Agent Orchestration](https://learn.microsoft.com/semantic-kernel/frameworks/agent/agent-orchestration?utm_source=chatgpt.com)
- CrewAI：[Production Architecture](https://github.com/crewAIInc/crewAI/blob/main/docs/v1.15.0/en/concepts/production-architecture.mdx?utm_source=chatgpt.com)
- Temporal：[Durable Execution](https://docs.temporal.io/durable-execution?utm_source=chatgpt.com)
- OpenHands：[Agent Canvas](https://github.com/OpenHands/docs/blob/main/openhands/usage/agent-canvas/overview.mdx?utm_source=chatgpt.com)、[Architecture](https://github.com/OpenHands/OpenHands/blob/main/README.md?utm_source=chatgpt.com)

### **2-2. どの技術を採用するべきか**

私の推奨は、次のような役割分担です。

第一候補

**LangGraph**

Orchestrationの中心となる状態遷移・条件分岐・実行グラフを管理する。

**OpenAI Agents SDK**

Agentの定義、専門Agentへの委任、ツール実行、ガードレールなどに利用する。

**Temporal（必要になった段階で導入）**

長時間実行、プロセス停止後の再開、堅牢なリトライ、外部承認待ちなどを担当する。

**Git Worktree + Docker等の隔離環境**

複数のコーディングAgentが同時に開発できる環境を提供する。

**MCP / A2A**

外部ツール・サービスや別のAgentシステムとの接続に利用する。

**OpenTelemetry**

Agentの実行状況、処理時間、エラー、モデル呼び出しなどを観測する。

ただし、LangGraphとOpenAI Agents SDKを最初から必ず併用する必要はありません。

LangGraphだけでもAgentの実行を実装できますし、Agents SDKだけでも多くのマルチエージェント構成を実現できます。

採用判断としては次のように考えます。

- 制御フローや状態遷移の複雑さが高いならLangGraphを中心にする。
- Agentの実行・委任・ツール利用をシンプルに構築したいならAgents SDKを中心にする。
- 両方の強みが必要な場合に限り、境界を明確にして組み合わせる。
- Temporalは、単なるタスク実行ではなく、障害復旧が必要な長時間ワークフローになった時点で検討する。

LangGraphは状態・ノード・エッジを明示的に管理する低レベルのオーケストレーション基盤であり、Temporalは実行の進捗そのものを障害に耐えて維持する基盤です。両者は競合するというより、異なる層の問題を解決します。

[image](https://www.google.com/s2/favicons?domain=https://github.com\&sz=32)

GitHub+2



## **3. AI Agent Orchestratorに必要な機能の全体像**

ここが最も重要です。

Orchestratorを実際に開発する場合、単なるAgent管理機能では不足します。

次の機能群を備えたシステムとして設計することを推奨します。

### **3-1. 機能体系**

| ID      | 機能領域                 | 必要な機能                                |
| ------- | -------------------- | ------------------------------------ |
| ORC-001 | Project Management   | プロジェクト、リポジトリ、環境管理                    |
| ORC-002 | Task Management      | タスク登録、分解、依存関係、優先順位                   |
| ORC-003 | Planning             | 計画生成、実行計画、再計画                        |
| ORC-004 | Agent Registry       | Agent登録、役割、能力、バージョン                  |
| ORC-005 | Agent Scheduling     | Agent選択、割り当て、実行スケジュール                |
| ORC-006 | Orchestration        | Sequential、Parallel、Conditional、Loop |
| ORC-007 | Execution Runtime    | Agent起動、停止、再開、タイムアウト                 |
| ORC-008 | Workspace Management | Worktree、ブランチ、作業領域管理                 |
| ORC-009 | Context Management   | コンテキスト、共有情報、成果物参照                    |
| ORC-010 | Tool Management      | MCP、API、CLI、外部ツール                    |
| ORC-011 | Git Management       | ブランチ、コミット、差分、マージ                     |
| ORC-012 | Conflict Management  | ファイル競合、依存関係、統合競合                     |
| ORC-013 | Review Management    | コードレビュー、設計レビュー                       |
| ORC-014 | Quality Management   | ビルド、テスト、静的解析、品質ゲート                   |
| ORC-015 | Approval Management  | 人間の承認、実行許可、変更許可                      |
| ORC-016 | Failure Management   | エラー分類、リトライ、再実行、復旧                    |
| ORC-017 | Security Management  | 権限、秘密情報、サンドボックス                      |
| ORC-018 | Observability        | ログ、トレース、メトリクス                        |
| ORC-019 | Cost Management      | トークン、API費用、実行時間                      |
| ORC-020 | Notification         | 実行開始、完了、失敗、承認要求                      |
| ORC-021 | Evaluation           | Agent評価、成果物評価、成功率                    |
| ORC-022 | Knowledge Management | 開発標準、仕様、設計、ナレッジ                      |
| ORC-023 | Model Management     | モデル選択、フォールバック、制限                     |
| ORC-024 | Policy Management    | 実行ポリシー、品質基準、禁止事項                     |
| ORC-025 | Dashboard            | タスク、Agent、実行状況の可視化                   |

これらは独立した25個のアプリケーションを作るという意味ではありません。論理的な機能領域として定義し、実装時には統合・分割します。

### **3-2. 特に重要な設計原則**

以下は、最初から標準として定義することを推奨します。

**原則1：タスクとAgentを分離する**

タスクはAgentの所有物にしません。

タスクを独立した管理対象とし、Agentはタスクを実行する担当者として扱います。

例えば、実装Agentが停止しても、タスクの状態や成果物、依存関係は維持されなければなりません。

**原則2：Agentの実行とタスクの完了を分離する**

Agentが正常終了しても、タスクが完了したとは限りません。

例えば、コードを書き終えたとしても、テストが失敗していれば完了ではありません。

- Agent Execution：実行処理の状態
- Task Status：タスクの状態
- Quality Status：品質判定
- Integration Status：統合判定

これらを別々に管理します。

**原則3：並列実行と統合を分離する**

並列実行できることと、安全に統合できることは別問題です。

必ず統合前のレビュー・テスト・競合確認を設けます。

**原則4：AIの判断とシステムの強制ルールを分離する**

AIには、タスク分解や担当選択などを任せます。

一方、以下はシステム側で強制します。

- 必須工程の省略禁止
- 権限外操作の禁止
- テスト未通過での完了禁止
- 承認が必要な操作の無断実行禁止
- 実行上限・コスト上限
- 作業領域の分離

**原則5：すべての実行を追跡可能にする**

誰が、どのタスクを、どのAgent・モデル・ツールで実行し、どの成果物を作成したかを追跡できるようにします。

## **4. 推奨するシステムアーキテクチャ**

次のようなレイヤー構造を推奨します。

**Presentation Layer**

Web UI / CLI / API / Dashboard

**Orchestration Control Plane**

Project / Task / Planning / Scheduling / Policy / Approval

**Execution & Coordination Layer**

Sequential Engine

Parallel Engine

Dependency Engine

Retry / Recovery Engine

**Agent Runtime Layer**

Planning Agent

Coding Agent

Review Agent

Testing Agent

Security Agent

Documentation Agent

**Execution Environment Layer**

Git Worktree

Docker / Sandbox

Terminal / CLI

MCP / External Tools

**Cross-cutting Infrastructure**

Database / Event Bus / Artifact Storage / Observability / Security / Cost Management / Audit Log

### **各レイヤーの責任**

| レイヤー           | 責任                |
| -------------- | ----------------- |
| Presentation   | 人間とのインターフェース      |
| Control Plane  | タスク・Agent・ポリシーの統制 |
| Coordination   | 実行順序・並列性・依存関係     |
| Agent Runtime  | AIモデルとAgentの実行    |
| Environment    | Git・ファイル・CLI等の実行  |
| Infrastructure | 状態永続化、イベント、監査、監視  |

特に、Control PlaneとAgent Runtimeを分離してください。

Agentの実行プロセスがクラッシュしても、Orchestratorがタスクの状態を保持し、別の実行プロセスに引き継げる構造が重要です。

## **5. Agent間の連携方式**

Orchestratorでは、すべてのタスクを同じ方法で実行するべきではありません。

少なくとも次の8種類をサポートする設計を推奨します。

| ID     | パターン                | 実行方式       | ソフトウェア開発での利用 |
| ------ | ------------------- | ---------- | ------------ |
| PAT-01 | Sequential          | 順次実行       | 要件→設計→実装     |
| PAT-02 | Parallel            | 並列実行       | 独立した機能の実装    |
| PAT-03 | Fan-out / Fan-in    | 分散・集約      | 複数観点の調査      |
| PAT-04 | DAG                 | 依存関係付き並列実行 | 複数機能の開発      |
| PAT-05 | Dynamic Routing     | 動的振り分け     | 専門Agentの選択   |
| PAT-06 | Handoff             | 担当引き継ぎ     | 実装からレビューへ    |
| PAT-07 | Evaluator-Optimizer | 評価・改善ループ   | コード品質改善      |
| PAT-08 | Hierarchical        | 階層型委任      | 大規模開発の統括     |

### **5-1. 最も推奨する方式：DAG + Dynamic Orchestration**

特におすすめなのが、DAG（有向非巡回グラフ）を基本にする方式です。

例えば、次のような開発を考えます。

\#chatgpt-mermaid-\_r_60o\_{font-family:-apple-system-body,ui-sans-serif,-apple-system,system-ui,"Segoe UI",Helvetica,"Apple Color Emoji",Arial,sans-serif,"Segoe UI Emoji","Segoe UI Symbol";font-size:16px;fill:rgb(13, 13, 13);}@keyframes edge-animation-frame{from{stroke-dashoffset:0;}}@keyframes dash{to{stroke-dashoffset:0;}}#chatgpt-mermaid-\_r_60o\_ .edge-animation-slow{stroke-dasharray:9,5!important;stroke-dashoffset:900;animation:dash 50s linear infinite;stroke-linecap:round;}#chatgpt-mermaid-\_r_60o\_ .edge-animation-fast{stroke-dasharray:9,5!important;stroke-dashoffset:900;animation:dash 20s linear infinite;stroke-linecap:round;}#chatgpt-mermaid-\_r_60o\_ .error-icon{fill:rgb(243, 243, 243);}#chatgpt-mermaid-\_r_60o\_ .error-text{fill:rgb(13, 13, 13);stroke:rgb(13, 13, 13);}#chatgpt-mermaid-\_r_60o\_ .edge-thickness-normal{stroke-width:1px;}#chatgpt-mermaid-\_r_60o\_ .edge-thickness-thick{stroke-width:3.5px;}#chatgpt-mermaid-\_r_60o\_ .edge-pattern-solid{stroke-dasharray:0;}#chatgpt-mermaid-\_r_60o\_ .edge-thickness-invisible{stroke-width:0;fill:none;}#chatgpt-mermaid-\_r_60o\_ .edge-pattern-dashed{stroke-dasharray:3;}#chatgpt-mermaid-\_r_60o\_ .edge-pattern-dotted{stroke-dasharray:2;}#chatgpt-mermaid-\_r_60o\_ .marker{fill:rgb(143, 143, 143);stroke:rgb(143, 143, 143);}#chatgpt-mermaid-\_r_60o\_ .marker.cross{stroke:rgb(143, 143, 143);}#chatgpt-mermaid-\_r_60o\_ svg{font-family:-apple-system-body,ui-sans-serif,-apple-system,system-ui,"Segoe UI",Helvetica,"Apple Color Emoji",Arial,sans-serif,"Segoe UI Emoji","Segoe UI Symbol";font-size:16px;}#chatgpt-mermaid-\_r_60o\_ p{margin:0;}#chatgpt-mermaid-\_r_60o\_ .label{font-family:-apple-system-body,ui-sans-serif,-apple-system,system-ui,"Segoe UI",Helvetica,"Apple Color Emoji",Arial,sans-serif,"Segoe UI Emoji","Segoe UI Symbol";color:rgb(13, 13, 13);}#chatgpt-mermaid-\_r_60o\_ .cluster-label text{fill:rgb(13, 13, 13);}#chatgpt-mermaid-\_r_60o\_ .cluster-label span{color:rgb(13, 13, 13);}#chatgpt-mermaid-\_r_60o\_ .cluster-label span p{background-color:transparent;}#chatgpt-mermaid-\_r_60o\_ .label text,#chatgpt-mermaid-\_r_60o\_ span{fill:rgb(13, 13, 13);color:rgb(13, 13, 13);}#chatgpt-mermaid-\_r_60o\_ .node rect,#chatgpt-mermaid-\_r_60o\_ .node circle,#chatgpt-mermaid-\_r_60o\_ .node ellipse,#chatgpt-mermaid-\_r_60o\_ .node polygon,#chatgpt-mermaid-\_r_60o\_ .node path{fill:rgb(222, 234, 251);stroke:rgb(83, 154, 248);stroke-width:1px;}#chatgpt-mermaid-\_r_60o\_ .rough-node .label text,#chatgpt-mermaid-\_r_60o\_ .node .label text,#chatgpt-mermaid-\_r_60o\_ .image-shape .label,#chatgpt-mermaid-\_r_60o\_ .icon-shape .label{text-anchor:middle;}#chatgpt-mermaid-\_r_60o\_ .node .katex path{fill:#000;stroke:#000;stroke-width:1px;}#chatgpt-mermaid-\_r_60o\_ .rough-node .label,#chatgpt-mermaid-\_r_60o\_ .node .label,#chatgpt-mermaid-\_r_60o\_ .image-shape .label,#chatgpt-mermaid-\_r_60o\_ .icon-shape .label{text-align:center;}#chatgpt-mermaid-\_r_60o\_ .node.clickable{cursor:pointer;}#chatgpt-mermaid-\_r_60o\_ .root .anchor path{fill:rgb(143, 143, 143)!important;stroke-width:0;stroke:rgb(143, 143, 143);}#chatgpt-mermaid-\_r_60o\_ .arrowheadPath{fill:rgb(143, 143, 143);}#chatgpt-mermaid-\_r_60o\_ .edgePath .path{stroke:rgb(143, 143, 143);stroke-width:1px;}#chatgpt-mermaid-\_r_60o\_ .flowchart-link{stroke:rgb(143, 143, 143);fill:none;}#chatgpt-mermaid-\_r_60o\_ .edgeLabel{background-color:rgb(252, 252, 252);text-align:center;}#chatgpt-mermaid-\_r_60o\_ .edgeLabel p{background-color:rgb(252, 252, 252);}#chatgpt-mermaid-\_r_60o\_ .edgeLabel rect{opacity:0.5;background-color:rgb(252, 252, 252);fill:rgb(252, 252, 252);}#chatgpt-mermaid-\_r_60o\_ .labelBkg{background-color:rgba(252, 252, 252, 0.5);}#chatgpt-mermaid-\_r_60o\_ .cluster rect{fill:rgb(243, 243, 243);stroke:rgba(0, 0, 0, 0.1);stroke-width:1px;}#chatgpt-mermaid-\_r_60o\_ .cluster text{fill:rgb(13, 13, 13);}#chatgpt-mermaid-\_r_60o\_ .cluster span{color:rgb(13, 13, 13);}#chatgpt-mermaid-\_r_60o\_ div.mermaidTooltip{position:absolute;text-align:center;max-width:200px;padding:2px;font-family:-apple-system-body,ui-sans-serif,-apple-system,system-ui,"Segoe UI",Helvetica,"Apple Color Emoji",Arial,sans-serif,"Segoe UI Emoji","Segoe UI Symbol";font-size:12px;background:rgb(243, 243, 243);border:1px solid rgba(0, 0, 0, 0.1);border-radius:2px;pointer-events:none;z-index:100;}#chatgpt-mermaid-\_r_60o\_ .flowchartTitleText{text-anchor:middle;font-size:18px;fill:rgb(13, 13, 13);}#chatgpt-mermaid-\_r_60o\_ rect.text{fill:none;stroke-width:0;}#chatgpt-mermaid-\_r_60o\_ .icon-shape,#chatgpt-mermaid-\_r_60o\_ .image-shape{background-color:rgb(252, 252, 252);text-align:center;}#chatgpt-mermaid-\_r_60o\_ .icon-shape p,#chatgpt-mermaid-\_r_60o\_ .image-shape p{background-color:rgb(252, 252, 252);padding:2px;}#chatgpt-mermaid-\_r_60o\_ .icon-shape .label rect,#chatgpt-mermaid-\_r_60o\_ .image-shape .label rect{opacity:0.5;background-color:rgb(252, 252, 252);fill:rgb(252, 252, 252);}#chatgpt-mermaid-\_r_60o\_ .label-icon{display:inline-block;height:1em;overflow:visible;vertical-align:-0.125em;}#chatgpt-mermaid-\_r_60o\_ .node .label-icon path{fill:currentColor;stroke:revert;stroke-width:revert;}#chatgpt-mermaid-\_r_60o\_ .node .neo-node{stroke:rgb(83, 154, 248);}#chatgpt-mermaid-\_r_60o\_ [data-look="neo"].node rect,#chatgpt-mermaid-\_r_60o\_ [data-look="neo"].cluster rect,#chatgpt-mermaid-\_r_60o\_ [data-look="neo"].node polygon{stroke:url(#chatgpt-mermaid-\_r_60o\_-gradient);filter:drop-shadow( 1px 2px 2px rgba(185,185,185,1));}#chatgpt-mermaid-\_r_60o\_ [data-look="neo"].swimlane.cluster rect{filter:none;}#chatgpt-mermaid-\_r_60o\_ [data-look="neo"].node path{stroke:url(#chatgpt-mermaid-\_r_60o\_-gradient);stroke-width:1px;}#chatgpt-mermaid-\_r_60o\_ [data-look="neo"].node .outer-path{filter:drop-shadow( 1px 2px 2px rgba(185,185,185,1));}#chatgpt-mermaid-\_r_60o\_ [data-look="neo"].node .neo-line path{stroke:rgb(83, 154, 248);filter:none;}#chatgpt-mermaid-\_r_60o\_ [data-look="neo"].node circle{stroke:url(#chatgpt-mermaid-\_r_60o\_-gradient);filter:drop-shadow( 1px 2px 2px rgba(185,185,185,1));}#chatgpt-mermaid-\_r_60o\_ [data-look="neo"].node circle .state-start{fill:#000000;}#chatgpt-mermaid-\_r_60o\_ [data-look="neo"].icon-shape .icon{fill:url(#chatgpt-mermaid-\_r_60o\_-gradient);filter:drop-shadow( 1px 2px 2px rgba(185,185,185,1));}#chatgpt-mermaid-\_r_60o\_ [data-look="neo"].icon-shape .icon-neo path{stroke:url(#chatgpt-mermaid-\_r_60o\_-gradient);filter:drop-shadow( 1px 2px 2px rgba(185,185,185,1));}#chatgpt-mermaid-\_r_60o\_ .node text{font-size:14px;font-weight:600;letter-spacing:normal;fill:rgb(0, 79, 153);}#chatgpt-mermaid-\_r_60o\_ .edgeLabels text{font-size:13px;font-weight:600;letter-spacing:-0.08px;fill:rgb(0, 79, 153);}#chatgpt-mermaid-\_r_60o\_ .node tspan[font-weight="normal"],#chatgpt-mermaid-\_r_60o\_ .edgeLabels tspan[font-weight="normal"]{font-weight:600;}#chatgpt-mermaid-\_r_60o\_ .edgeLabel .label rect{opacity:1;rx:13px;ry:13px;fill:rgb(245, 250, 255);stroke:rgb(206, 219, 229);stroke-width:1px;}#chatgpt-mermaid-\_r_60o\_ .node rect,#chatgpt-mermaid-\_r_60o\_ .node circle,#chatgpt-mermaid-\_r_60o\_ .node ellipse,#chatgpt-mermaid-\_r_60o\_ .node polygon,#chatgpt-mermaid-\_r_60o\_ .node path{fill:rgb(229, 243, 255);stroke:rgba(0, 0, 0, 0.1);stroke-width:1px;}#chatgpt-mermaid-\_r_60o\_ .node rect{rx:16px;ry:16px;}#chatgpt-mermaid-\_r_60o\_ .mermaid-decision .label-container{fill:rgb(245, 250, 255);stroke:rgb(206, 219, 229);stroke-dasharray:2,2;}#chatgpt-mermaid-\_r_60o\_ .edgePaths .flowchart-link{stroke:rgb(143, 143, 143);stroke-width:1px;stroke-linecap:round;stroke-linejoin:round;}#chatgpt-mermaid-\_r_60o\_ .marker{fill:rgb(143, 143, 143);stroke:rgb(143, 143, 143);}#chatgpt-mermaid-\_r_60o\_ :root{--mermaid-font-family:-apple-system-body,ui-sans-serif,-apple-system,system-ui,"Segoe UI",Helvetica,"Apple Color Emoji",Arial,sans-serif,"Segoe UI Emoji","Segoe UI Symbol";}要件分析実装計画API実装UI実装DB設計・実装結合テストコードレビュー品質ゲートGit統合

API、UI、DBは依存関係を満たせば並列実行できます。

しかし、結合テストは3つの実装が完了するまで開始できません。

このような依存関係をOrchestratorが管理します。

重要なのは、DAGの構築をすべてAI任せにしないことです。

- AI：タスク分解、依存関係の提案、担当Agentの選択
- Orchestrator：依存関係の検証、実行可能タスクの判定、実行制御
- 品質ゲート：テスト・レビューなどの完了判定

この3つを分けます。

### **5-2. Agent間の通信方式**

Agent間の情報共有も設計が必要です。

推奨するのは、自由な会話だけに依存しない方式です。

| 情報            | 推奨方式                   |
| ------------- | ---------------------- |
| タスク依頼         | 構造化されたTask Contract    |
| タスク状態         | 中央データベース               |
| 成果物           | Git・Artifact Storage   |
| 仕様・設計         | バージョン管理された文書           |
| Agent間の通知     | Event / Message        |
| 実行ログ          | Trace / Structured Log |
| 外部ツール接続       | MCP                    |
| 別システムのAgent接続 | A2A                    |

Agentが別のAgentに依頼するときは、最低限次の情報を渡します。

- Task ID
- 目的
- 入力情報
- 前提条件
- 依存タスク
- 担当Agent
- 作業範囲
- 成果物の形式
- 完了条件
- 禁止事項
- 実行期限

これにより、Agent間の認識違いを減らせます。

## **6. MCP・A2Aによる拡張性**

ここは将来の拡張を考えるうえで重要です。

### **6-1. MCP：Model Context Protocol**

[Model Context Protocol Logo PNG Vector (SVG) Free Download](https://images.openai.com/static-rsc-4/h7VA6-hGEp5n6mEJI-Ez5JNJlS6d97gtggKF9sMxE4PUEMikyAcFVOYNgi4QpYeHdL-7NRCGKgPk7FeQavic8yBtCIuYzNwbEgjvM2KuEfd03oLOfCQD9nW1ULW-QIKNsaIcHepFFZRkr95PTZg_27m2f0hxwtaVEBaTB0XB9Ds?purpose=inline)

**Model Context Protocol**

AI Agentと外部ツール・データソースを接続するためのプロトコル。

[公式アーキテクチャ](https://github.com/modelcontextprotocol/modelcontextprotocol/blob/main/docs/docs/2026-07-28/learn/architecture.mdx?utm_source=chatgpt.com) / [仕様](https://github.com/modelcontextprotocol/modelcontextprotocol/blob/main/docs/specification/2026-07-28/basic/index.mdx?utm_source=chatgpt.com)

例えば、以下をMCP経由で提供できます。

- Git操作
- ファイル検索
- データベース操作
- テスト実行
- Issue管理
- CI/CD操作
- ドキュメント参照
- 開発標準の参照

MCPは、基本的にAgentが利用するツール・コンテキストの接続方式です。

MCPそのものが、タスク全体の実行計画やAgentのライフサイクルを管理するOrchestratorではありません。

この責任分担を守ることが重要です。

### **6-2. A2A：Agent2Agent Protocol**

[Google’s A2A Protocol: A New Standard for AI Agent Interoperability](https://images.openai.com/static-rsc-4/rzW1MkVP2arGvfo-HGR2blxAo5Qo3Q94IW5u8hQ1MZHMCwhcvZde8ypKVra0Ms27w2M0G0uPs68AXJfcEaBDQghp-W1R1ZKONfnfjOzMt6rIL6SiNE6hj9rs5x9eJFDLf3eClQ0_apJZA4mSg9y56EtdN-cZ0iZmj_z6BvsF52k?purpose=inline)

**Agent2Agent Protocol**

異なるAgentやAgentプラットフォーム間の相互運用を目的とするプロトコル。

[Google公式発表](https://developers.googleblog.com/en/a2a-a-new-era-of-agent-interoperability/?utm_source=chatgpt.com) / [Linux Foundation発表](https://www.linuxfoundation.org/press/linux-foundation-launches-the-agent2agent-protocol-project-to-enable-secure-intelligent-communication-between-ai-agents?utm_source=chatgpt.com)

例えば、将来的には次のような構成を実現できます。

- 自作Orchestratorから外部の設計Agentを呼び出す。
- 外部のコードレビューAgentにレビューを依頼する。
- 別の組織・システムのAgentと協調する。
- 複数のAgent実行基盤を統合する。

**MCPとA2Aの使い分け**

| 項目               | MCP                     | A2A            |
| ---------------- | ----------------------- | -------------- |
| 主目的              | ツール・コンテキスト接続            | Agent間連携       |
| 接続対象             | Tools、Resources、Prompts | Agent          |
| 主な利用             | Git、DB、API              | 外部の専門Agent     |
| Orchestratorとの関係 | 実行能力を提供                 | 他のAgentシステムと連携 |

最初からA2A対応を必須にする必要はありません。ただし、内部のAgent通信を将来A2Aに接続できるように、独自のTask Contractと通信インターフェースを定義しておくことをおすすめします。

## **7. Gitを中心にした並列開発の実行方式**

今回の構想では、ここが最重要の実装領域になります。

### **7-1. Agentごとに独立した作業環境を持たせる**

Git Worktreeを利用する構成を推奨します。

[git worktreeでAI時代の並列開発を試す。Codexに別ブランチを同時に任せるには | araisun.com](https://images.openai.com/static-rsc-4/Dyk8D0wW-G1AhVCEqkOgjkCidS-oIwUy8_U6PahGphpLLNtBPNohg_zJOZ6yQzpRNX-tDyWIsT8Rm0b9BGkTe-7MlQGa1SN4PIFSFvgtFjDlFOGr3mcphaAICS-RFIIn6rX8uv_uFfceULS332LpjpI3hqdAvyRjuMiKmEmCBCo?purpose=inline)

[araisun.com](https://araisun.com/git-worktree-parallel-ai-codex/?utm_source=chatgpt.com)

例えば、1つのリポジトリから次のような作業環境を用意します。

| Agent   | Branch         | Workspace        |
| ------- | -------------- | ---------------- |
| Agent A | `feature/api`  | `worktrees/api`  |
| Agent B | `feature/ui`   | `worktrees/ui`   |
| Agent C | `feature/db`   | `worktrees/db`   |
| Agent D | `feature/test` | `worktrees/test` |

それぞれのAgentは独立してファイルを編集し、コミットします。

メインの作業領域を直接共有してはいけません。

### **7-2. 推奨する開発フロー**

\#chatgpt-mermaid-\_r_61u\_{font-family:-apple-system-body,ui-sans-serif,-apple-system,system-ui,"Segoe UI",Helvetica,"Apple Color Emoji",Arial,sans-serif,"Segoe UI Emoji","Segoe UI Symbol";font-size:16px;fill:rgb(13, 13, 13);}@keyframes edge-animation-frame{from{stroke-dashoffset:0;}}@keyframes dash{to{stroke-dashoffset:0;}}#chatgpt-mermaid-\_r_61u\_ .edge-animation-slow{stroke-dasharray:9,5!important;stroke-dashoffset:900;animation:dash 50s linear infinite;stroke-linecap:round;}#chatgpt-mermaid-\_r_61u\_ .edge-animation-fast{stroke-dasharray:9,5!important;stroke-dashoffset:900;animation:dash 20s linear infinite;stroke-linecap:round;}#chatgpt-mermaid-\_r_61u\_ .error-icon{fill:rgb(243, 243, 243);}#chatgpt-mermaid-\_r_61u\_ .error-text{fill:rgb(13, 13, 13);stroke:rgb(13, 13, 13);}#chatgpt-mermaid-\_r_61u\_ .edge-thickness-normal{stroke-width:1px;}#chatgpt-mermaid-\_r_61u\_ .edge-thickness-thick{stroke-width:3.5px;}#chatgpt-mermaid-\_r_61u\_ .edge-pattern-solid{stroke-dasharray:0;}#chatgpt-mermaid-\_r_61u\_ .edge-thickness-invisible{stroke-width:0;fill:none;}#chatgpt-mermaid-\_r_61u\_ .edge-pattern-dashed{stroke-dasharray:3;}#chatgpt-mermaid-\_r_61u\_ .edge-pattern-dotted{stroke-dasharray:2;}#chatgpt-mermaid-\_r_61u\_ .marker{fill:rgb(143, 143, 143);stroke:rgb(143, 143, 143);}#chatgpt-mermaid-\_r_61u\_ .marker.cross{stroke:rgb(143, 143, 143);}#chatgpt-mermaid-\_r_61u\_ svg{font-family:-apple-system-body,ui-sans-serif,-apple-system,system-ui,"Segoe UI",Helvetica,"Apple Color Emoji",Arial,sans-serif,"Segoe UI Emoji","Segoe UI Symbol";font-size:16px;}#chatgpt-mermaid-\_r_61u\_ p{margin:0;}#chatgpt-mermaid-\_r_61u\_ .label{font-family:-apple-system-body,ui-sans-serif,-apple-system,system-ui,"Segoe UI",Helvetica,"Apple Color Emoji",Arial,sans-serif,"Segoe UI Emoji","Segoe UI Symbol";color:rgb(13, 13, 13);}#chatgpt-mermaid-\_r_61u\_ .cluster-label text{fill:rgb(13, 13, 13);}#chatgpt-mermaid-\_r_61u\_ .cluster-label span{color:rgb(13, 13, 13);}#chatgpt-mermaid-\_r_61u\_ .cluster-label span p{background-color:transparent;}#chatgpt-mermaid-\_r_61u\_ .label text,#chatgpt-mermaid-\_r_61u\_ span{fill:rgb(13, 13, 13);color:rgb(13, 13, 13);}#chatgpt-mermaid-\_r_61u\_ .node rect,#chatgpt-mermaid-\_r_61u\_ .node circle,#chatgpt-mermaid-\_r_61u\_ .node ellipse,#chatgpt-mermaid-\_r_61u\_ .node polygon,#chatgpt-mermaid-\_r_61u\_ .node path{fill:rgb(222, 234, 251);stroke:rgb(83, 154, 248);stroke-width:1px;}#chatgpt-mermaid-\_r_61u\_ .rough-node .label text,#chatgpt-mermaid-\_r_61u\_ .node .label text,#chatgpt-mermaid-\_r_61u\_ .image-shape .label,#chatgpt-mermaid-\_r_61u\_ .icon-shape .label{text-anchor:middle;}#chatgpt-mermaid-\_r_61u\_ .node .katex path{fill:#000;stroke:#000;stroke-width:1px;}#chatgpt-mermaid-\_r_61u\_ .rough-node .label,#chatgpt-mermaid-\_r_61u\_ .node .label,#chatgpt-mermaid-\_r_61u\_ .image-shape .label,#chatgpt-mermaid-\_r_61u\_ .icon-shape .label{text-align:center;}#chatgpt-mermaid-\_r_61u\_ .node.clickable{cursor:pointer;}#chatgpt-mermaid-\_r_61u\_ .root .anchor path{fill:rgb(143, 143, 143)!important;stroke-width:0;stroke:rgb(143, 143, 143);}#chatgpt-mermaid-\_r_61u\_ .arrowheadPath{fill:rgb(143, 143, 143);}#chatgpt-mermaid-\_r_61u\_ .edgePath .path{stroke:rgb(143, 143, 143);stroke-width:1px;}#chatgpt-mermaid-\_r_61u\_ .flowchart-link{stroke:rgb(143, 143, 143);fill:none;}#chatgpt-mermaid-\_r_61u\_ .edgeLabel{background-color:rgb(252, 252, 252);text-align:center;}#chatgpt-mermaid-\_r_61u\_ .edgeLabel p{background-color:rgb(252, 252, 252);}#chatgpt-mermaid-\_r_61u\_ .edgeLabel rect{opacity:0.5;background-color:rgb(252, 252, 252);fill:rgb(252, 252, 252);}#chatgpt-mermaid-\_r_61u\_ .labelBkg{background-color:rgba(252, 252, 252, 0.5);}#chatgpt-mermaid-\_r_61u\_ .cluster rect{fill:rgb(243, 243, 243);stroke:rgba(0, 0, 0, 0.1);stroke-width:1px;}#chatgpt-mermaid-\_r_61u\_ .cluster text{fill:rgb(13, 13, 13);}#chatgpt-mermaid-\_r_61u\_ .cluster span{color:rgb(13, 13, 13);}#chatgpt-mermaid-\_r_61u\_ div.mermaidTooltip{position:absolute;text-align:center;max-width:200px;padding:2px;font-family:-apple-system-body,ui-sans-serif,-apple-system,system-ui,"Segoe UI",Helvetica,"Apple Color Emoji",Arial,sans-serif,"Segoe UI Emoji","Segoe UI Symbol";font-size:12px;background:rgb(243, 243, 243);border:1px solid rgba(0, 0, 0, 0.1);border-radius:2px;pointer-events:none;z-index:100;}#chatgpt-mermaid-\_r_61u\_ .flowchartTitleText{text-anchor:middle;font-size:18px;fill:rgb(13, 13, 13);}#chatgpt-mermaid-\_r_61u\_ rect.text{fill:none;stroke-width:0;}#chatgpt-mermaid-\_r_61u\_ .icon-shape,#chatgpt-mermaid-\_r_61u\_ .image-shape{background-color:rgb(252, 252, 252);text-align:center;}#chatgpt-mermaid-\_r_61u\_ .icon-shape p,#chatgpt-mermaid-\_r_61u\_ .image-shape p{background-color:rgb(252, 252, 252);padding:2px;}#chatgpt-mermaid-\_r_61u\_ .icon-shape .label rect,#chatgpt-mermaid-\_r_61u\_ .image-shape .label rect{opacity:0.5;background-color:rgb(252, 252, 252);fill:rgb(252, 252, 252);}#chatgpt-mermaid-\_r_61u\_ .label-icon{display:inline-block;height:1em;overflow:visible;vertical-align:-0.125em;}#chatgpt-mermaid-\_r_61u\_ .node .label-icon path{fill:currentColor;stroke:revert;stroke-width:revert;}#chatgpt-mermaid-\_r_61u\_ .node .neo-node{stroke:rgb(83, 154, 248);}#chatgpt-mermaid-\_r_61u\_ [data-look="neo"].node rect,#chatgpt-mermaid-\_r_61u\_ [data-look="neo"].cluster rect,#chatgpt-mermaid-\_r_61u\_ [data-look="neo"].node polygon{stroke:url(#chatgpt-mermaid-\_r_61u\_-gradient);filter:drop-shadow( 1px 2px 2px rgba(185,185,185,1));}#chatgpt-mermaid-\_r_61u\_ [data-look="neo"].swimlane.cluster rect{filter:none;}#chatgpt-mermaid-\_r_61u\_ [data-look="neo"].node path{stroke:url(#chatgpt-mermaid-\_r_61u\_-gradient);stroke-width:1px;}#chatgpt-mermaid-\_r_61u\_ [data-look="neo"].node .outer-path{filter:drop-shadow( 1px 2px 2px rgba(185,185,185,1));}#chatgpt-mermaid-\_r_61u\_ [data-look="neo"].node .neo-line path{stroke:rgb(83, 154, 248);filter:none;}#chatgpt-mermaid-\_r_61u\_ [data-look="neo"].node circle{stroke:url(#chatgpt-mermaid-\_r_61u\_-gradient);filter:drop-shadow( 1px 2px 2px rgba(185,185,185,1));}#chatgpt-mermaid-\_r_61u\_ [data-look="neo"].node circle .state-start{fill:#000000;}#chatgpt-mermaid-\_r_61u\_ [data-look="neo"].icon-shape .icon{fill:url(#chatgpt-mermaid-\_r_61u\_-gradient);filter:drop-shadow( 1px 2px 2px rgba(185,185,185,1));}#chatgpt-mermaid-\_r_61u\_ [data-look="neo"].icon-shape .icon-neo path{stroke:url(#chatgpt-mermaid-\_r_61u\_-gradient);filter:drop-shadow( 1px 2px 2px rgba(185,185,185,1));}#chatgpt-mermaid-\_r_61u\_ .node text{font-size:14px;font-weight:600;letter-spacing:normal;fill:rgb(0, 79, 153);}#chatgpt-mermaid-\_r_61u\_ .edgeLabels text{font-size:13px;font-weight:600;letter-spacing:-0.08px;fill:rgb(0, 79, 153);}#chatgpt-mermaid-\_r_61u\_ .node tspan[font-weight="normal"],#chatgpt-mermaid-\_r_61u\_ .edgeLabels tspan[font-weight="normal"]{font-weight:600;}#chatgpt-mermaid-\_r_61u\_ .edgeLabel .label rect{opacity:1;rx:13px;ry:13px;fill:rgb(245, 250, 255);stroke:rgb(206, 219, 229);stroke-width:1px;}#chatgpt-mermaid-\_r_61u\_ .node rect,#chatgpt-mermaid-\_r_61u\_ .node circle,#chatgpt-mermaid-\_r_61u\_ .node ellipse,#chatgpt-mermaid-\_r_61u\_ .node polygon,#chatgpt-mermaid-\_r_61u\_ .node path{fill:rgb(229, 243, 255);stroke:rgba(0, 0, 0, 0.1);stroke-width:1px;}#chatgpt-mermaid-\_r_61u\_ .node rect{rx:16px;ry:16px;}#chatgpt-mermaid-\_r_61u\_ .mermaid-decision .label-container{fill:rgb(245, 250, 255);stroke:rgb(206, 219, 229);stroke-dasharray:2,2;}#chatgpt-mermaid-\_r_61u\_ .edgePaths .flowchart-link{stroke:rgb(143, 143, 143);stroke-width:1px;stroke-linecap:round;stroke-linejoin:round;}#chatgpt-mermaid-\_r_61u\_ .marker{fill:rgb(143, 143, 143);stroke:rgb(143, 143, 143);}#chatgpt-mermaid-\_r_61u\_ :root{--mermaid-font-family:-apple-system-body,ui-sans-serif,-apple-system,system-ui,"Segoe UI",Helvetica,"Apple Color Emoji",Arial,sans-serif,"Segoe UI Emoji","Segoe UI Symbol";}Orchestrator: タスク受領タスク分解・依存関係決定Agentへの割り当てGit Worktree作成Agent並列実行個別テスト・静的解析成果物・差分提出独立レビュー品質ゲート修正タスク発行統合ブランチへマージ統合テスト統合成功?競合・不具合の解消完了判定・成果物登録不合格合格NoYes

### **7-3. Git統合の重要ルール**

以下を標準化することをおすすめします。

1. Agentごとに専用ブランチを割り当てる。
2. Agentごとに専用Worktreeを割り当てる。
3. 同じファイルを複数Agentが同時編集しないようにする。
4. 共有ファイルは事前に担当を決める。
5. コミットはタスク単位にする。
6. 統合前に差分レビューを実施する。
7. 必須テストが成功しない変更は統合しない。
8. マージ操作はOrchestrator側で管理する。
9. 失敗した統合は追跡可能な状態で再実行する。
10. 作業完了後にWorktreeを適切にクリーンアップする。

### **7-4. ファイル競合を事前に防ぐ**

Gitのマージ競合だけでなく、論理的な競合も防ぐ必要があります。

例えば、2つのAgentが異なるファイルを変更していても、同じAPI仕様を異なる前提で実装する場合があります。

そこで、タスク割り当て時に次の情報を持たせます。

- 対象ファイル
- 編集可能ファイル
- 編集禁止ファイル
- 共有ファイル
- 依存する仕様
- 依存するAPI
- 変更対象のモジュール

さらに、ファイル単位・モジュール単位の排他制御を設けると効果的です。

ただし、排他制御だけに頼らず、モジュール境界とインターフェースを先に定義することが本質的な解決策です。

## **8. タスク管理と状態管理**

Orchestratorを安定稼働させるには、状態管理を厳密に設計する必要があります。

### **8-1. タスク状態**

以下の状態を推奨します。

1. **BACKLOG**

   未着手
2. **PLANNING**

   計画・分解中
3. **READY**

   実行可能・依存条件充足
4. **ASSIGNED**

   Agent割り当て済み
5. **IN_PROGRESS**

   実行中
6. **REVIEW**

   レビュー中
7. **VERIFYING**

   テスト・品質検証中
8. **INTEGRATING**

   統合中
9. **DONE**

   完了条件をすべて満たした状態

例外状態

BLOCKED

WAITING_APPROVAL

FAILED

CANCELLED

RETRYING

注意点として、BLOCKEDやWAITING_APPROVALは単純な失敗ではありません。再開可能な状態として扱います。

### **8-2. タスクと実行履歴のデータモデル**

最低限、次のエンティティを持たせます。

| エンティティ         | 管理対象             |
| -------------- | ---------------- |
| Project        | プロジェクト           |
| Repository     | Gitリポジトリ         |
| Task           | 開発タスク            |
| TaskDependency | タスク依存関係          |
| Agent          | Agent定義          |
| AgentExecution | Agentの実行インスタンス   |
| Workspace      | Worktree・Sandbox |
| Artifact       | 成果物              |
| Review         | レビュー結果           |
| Approval       | 承認履歴             |
| Event          | 状態変更イベント         |
| Trace          | 実行トレース           |
| ModelUsage     | モデル利用量・費用        |
| Policy         | 実行ポリシー           |

特に、TaskとAgentExecutionは別テーブルにしてください。

同じTaskを複数回実行した場合にも、以前の実行履歴を消さずに保持できるようにします。

### **8-3. 冪等性と再実行**

同じタスクが二重に実行されても、予期しない成果物や重複操作が発生しない設計が必要です。

- Task IDによる一意識別
- Execution IDによる実行単位の識別
- Idempotency Key
- リトライ回数
- タイムアウト
- チェックポイント
- 再実行可能な操作と不可能な操作の区別

長時間の実行では、途中経過を保存して再開できる仕組みを持たせます。

TemporalのDurable ExecutionやLangGraphのPersistenceは、この設計を検討する際の有力な参考になります。

[image](https://www.google.com/s2/favicons?domain=https://docs.temporal.io\&sz=32)

Temporal Documentation+2



## **9. セキュリティ・ガバナンス**

自律型Agentを複数稼働させる場合、セキュリティは後付けにしないことを強く推奨します。

### **9-1. 権限管理**

| 操作       | 推奨制御           |
| -------- | -------------- |
| ファイル参照   | 許可された範囲のみ      |
| ファイル編集   | 担当タスクの範囲内      |
| Gitコミット  | 専用ブランチ         |
| Gitマージ   | Orchestrator管理 |
| 外部API利用  | 許可リスト          |
| データベース変更 | 環境別の制御         |
| 本番デプロイ   | 人間の承認          |
| 秘密情報参照   | 最小権限           |
| シェルコマンド  | サンドボックス内       |

### **9-2. 必ず実装したいセキュリティ機能**

- Agentごとの最小権限
- コンテナまたはVMによる隔離
- ネットワークアクセス制御
- Secret Management
- MCPサーバーの信頼性・権限管理
- プロンプトインジェクション対策
- 外部入力の検証
- 危険操作の承認
- 監査ログ
- 実行時間・費用の上限
- 異常実行の停止

MCPはツールを接続するための仕組みであり、接続したツールを無条件に信頼してよいわけではありません。ツールごとに権限と利用範囲を制御する必要があります。

[image](https://www.google.com/s2/favicons?domain=https://github.com\&sz=32)

GitHub+2



## **10. Observability：Agentの実行状況を可視化する**

Orchestratorには、通常のアプリケーション監視に加えてAgent特有の監視が必要です。

推奨するのは、OpenTelemetryを基本にすることです。

[GenAI Agent Semantic Conventions](https://github.com/open-telemetry/semantic-conventions-genai/blob/main/docs/gen-ai/gen-ai-agent-spans.md?utm_source=chatgpt.com) / [GenAI Observability Specifications](https://github.com/open-telemetry/semantic-conventions-genai/blob/main/docs/gen-ai/README.md?utm_source=chatgpt.com)

管理すべき指標は次のとおりです。

| 指標                       | 内容         |
| ------------------------ | ---------- |
| Task Success Rate        | タスク成功率     |
| Agent Success Rate       | Agent実行成功率 |
| Retry Rate               | 再実行率       |
| Failure Rate             | 失敗率        |
| Task Lead Time           | タスク所要時間    |
| Queue Time               | 実行待ち時間     |
| Parallelism              | 同時実行数      |
| Token Usage              | トークン消費     |
| Cost per Task            | タスク単価      |
| Review Pass Rate         | レビュー合格率    |
| Test Pass Rate           | テスト成功率     |
| Integration Failure Rate | 統合失敗率      |

### **推奨する実行トレース**

例えば、次のように一つの開発タスクを追跡します。

```

Project
  └─ Task: TASK-001
      ├─ Planning Agent
      │    └─ Execution: EXEC-001
      ├─ API Agent
      │    └─ Execution: EXEC-002
      │         ├─ LLM Call
      │         ├─ Tool Call
      │         └─ Git Commit
      ├─ UI Agent
      │    └─ Execution: EXEC-003
      ├─ Review Agent
      │    └─ Execution: EXEC-004
      └─ Integration
           └─ Execution: EXEC-005

```

タスクIDから、すべてのAgent実行、モデル呼び出し、Git差分、テスト結果、レビュー結果をたどれるようにします。

また、プロンプトや成果物の内容は機密情報を含む可能性があるため、トレースに記録する情報も制御してください。

## **11. 実装する場合の推奨技術スタック**

最初から大規模なマイクロサービスにする必要はありません。

まずはモジュール分割された単一アプリケーションとして実装し、必要に応じて実行ワーカーを分離する方式がよいと思います。

### **11-1. 推奨構成**

| 領域                     | 推奨技術                              | 用途             |
| ---------------------- | --------------------------------- | -------------- |
| Backend                | Python                            | Orchestrator本体 |
| API                    | FastAPI                           | REST API       |
| Agent Orchestration    | LangGraph                         | 状態・実行グラフ       |
| Agent SDK              | OpenAI Agents SDK等                | Agent実行        |
| Database               | PostgreSQL                        | タスク・状態管理       |
| Cache                  | Redis                             | キャッシュ・短期制御     |
| Event                  | PostgreSQL Outbox / Redis Streams | イベント配信         |
| Durable Workflow       | Temporal                          | 長時間処理・復旧       |
| Workspace              | Git Worktree                      | Git作業領域        |
| Sandbox                | Docker                            | Agent実行環境      |
| Tool Integration       | MCP                               | 外部ツール接続        |
| Agent Interoperability | A2A                               | 外部Agent接続      |
| Observability          | OpenTelemetry                     | トレース・メトリクス     |
| Frontend               | React / Next.js                   | Dashboard      |
| CI/CD                  | GitHub Actions                    | 自動テスト・統合       |

これは推奨候補であり、すべてを初期導入するという意味ではありません。

### **11-2. 推奨する初期構成**

初期導入推奨

**シンプルな構成から開始**

**Python + FastAPI**

API・管理機能

**LangGraph**

実行制御

**PostgreSQL**

状態管理

**Git Worktree**

並列開発

**Docker**

実行隔離

**OpenTelemetry**

実行監視

後から追加

- Temporal
- A2A
- 高度なイベント基盤
- 分散Agent実行サーバー
- 高度なコスト最適化

## **12. AI Agent Orchestratorの開発ロードマップ**

一度にすべて実装するのではなく、段階的に構築することを推奨します。

1. **Phase 1：Single Agent Execution**

   最初に実装
   - Agent登録・実行
   - Task管理
   - Git操作
   - 実行ログ
   - 完了判定

   まず1つのAgentをOrchestratorから確実に制御できるようにする。
2. **Phase 2：Parallel Agent Execution**
   - 複数Agentの並列起動
   - Git Worktree
   - ブランチ管理
   - タスク依存関係
   - 実行上限

   複数Agentによる同時開発を実現する。
3. **Phase 3：Quality & Integration**
   - レビューAgent
   - テストAgent
   - 品質ゲート
   - 自動マージ制御
   - 競合管理

   開発から統合までの品質を保証する。
4. **Phase 4：Autonomous Orchestration**
   - AIによるタスク分解
   - 動的Agent選択
   - 再計画
   - 自動リトライ
   - Evaluator-Optimizer

   人間の指示から開発タスクを自律的に進められるようにする。
5. **Phase 5：Enterprise Governance**
   - 権限管理
   - 人間の承認
   - 監査ログ
   - コスト管理
   - セキュリティポリシー

   安全に継続運用できる基盤にする。
6. **Phase 6：Distributed Agent Platform**
   - A2A
   - 複数Agent Runtime
   - 複数モデルプロバイダー
   - 分散実行
   - 高可用性

   外部Agentや複数の開発環境まで統合する。

### **Phase 1〜3で完成させるべきもの**

最初の目標は、次の一連の処理を自動化することです。

## **最初の完成形**

1. 人間が開発タスクを登録する。
2. Orchestratorがタスクを分解する。
3. 複数Agentにタスクを割り当てる。
4. Git Worktreeを自動作成する。
5. Agentが独立して実装する。
6. レビューAgentが差分を検証する。
7. テストAgentがテストを実行する。
8. 品質ゲートを通過した変更を統合する。
9. 人間に結果を報告する。

ここまでを最初の実用目標にする

## **13. 開発標準規約との統合**

ここは、現在整備しているソフトウェア開発標準規約と密接に関係します。

AI Agent Orchestratorは、独立した開発ツールとして作るよりも、**開発標準を実行するための基盤**として設計することをおすすめします。

### **13-1. 標準とOrchestratorの責任分担**

| 文書体系  | 定義するもの          | Orchestratorでの役割 |
| ----- | --------------- | ---------------- |
| 正式な標準 | 守るべき原則・規則・必須条件  | 強制する             |
| 下位標準  | 工程・成果物・品質基準     | 実行条件として管理する      |
| 実装ガイド | 具体的な手順・ツール・実装方法 | Agentに実行させる      |

例えば、次のように対応させます。

| 開発標準の定義    | Orchestratorの機能                     |
| ---------- | ----------------------------------- |
| 工程定義       | Workflow Engine                     |
| 工程ID       | Phase / Stage ID                    |
| Process ID | Process Registry                    |
| 工程完了基準     | Quality Gate                        |
| 成果物定義      | Artifact Registry                   |
| レビュー基準     | Review Engine                       |
| 開発ガバナンス    | Policy Engine                       |
| AI並列開発標準   | Agent Scheduler / Workspace Manager |

重要なのは、開発標準と実行ロジックを二重管理しないことです。

例えば、標準で「実装完了には単体テスト成功が必要」と定めているなら、その条件をOrchestratorの品質ゲートに反映します。

Agentのプロンプトにだけ記載するのではなく、システム側でも検証します。

### **13-2. Orchestratorに持たせる標準情報**

次のようなマスタを管理することをおすすめします。

| マスタ                      | 管理内容      |
| ------------------------ | --------- |
| Phase Master             | 開発工程      |
| Process Master           | 開発プロセス    |
| Activity Master          | 作業活動      |
| Artifact Master          | 成果物       |
| Quality Gate Master      | 完了条件      |
| Agent Role Master        | Agentの役割  |
| Agent Capability Master  | Agentの能力  |
| Task Template Master     | タスクテンプレート |
| Workflow Template Master | 実行ワークフロー  |
| Policy Master            | 実行ポリシー    |

これにより、標準の改訂に合わせてOrchestratorの動作を変更できるようになります。

## **14. docs配下の文書構成案**

Orchestrator自体の開発にも、標準化された文書体系が必要です。

次の構成を推奨します。

```
docs/
├── 00-governance/
│   ├── architecture-principles.md
│   ├── security-governance.md
│   └── development-governance.md
│
├── 01-requirements/
│   ├── product-requirements.md
│   ├── functional-requirements.md
│   └── non-functional-requirements.md
│
├── 02-architecture/
│   ├── system-architecture.md
│   ├── component-architecture.md
│   ├── data-architecture.md
│   ├── execution-architecture.md
│   └── integration-architecture.md
│
├── 03-agent/
│   ├── agent-registry.md
│   ├── agent-role-catalog.md
│   ├── agent-capability-catalog.md
│   └── agent-contract.md
│
├── 04-orchestration/
│   ├── orchestration-patterns.md
│   ├── workflow-catalog.md
│   ├── task-lifecycle.md
│   ├── task-dependency.md
│   └── scheduling-rules.md
│
├── 05-execution/
│   ├── agent-runtime.md
│   ├── workspace-management.md
│   ├── git-integration.md
│   ├── sandbox-management.md
│   └── failure-recovery.md
│
├── 06-quality/
│   ├── review-standard.md
│   ├── testing-standard.md
│   ├── quality-gates.md
│   └── integration-standard.md
│
├── 07-security/
│   ├── authorization.md
│   ├── secret-management.md
│   ├── tool-security.md
│   └── audit-standard.md
│
├── 08-observability/
│   ├── logging.md
│   ├── tracing.md
│   ├── metrics.md
│   └── cost-management.md
│
├── 09-operations/
│   ├── deployment.md
│   ├── monitoring.md
│   ├── backup-recovery.md
│   └── incident-management.md
│
├── 10-implementation/
│   ├── technology-stack.md
│   ├── database-design.md
│   ├── api-design.md
│   └── implementation-guidelines.md
│
└── references/
    ├── official-documentation.md
    ├── architecture-research.md
    └── technology-comparison.md
```

これは実装ガイドを含む構成案です。正式な標準・下位標準・実装ガイドの分類を維持するなら、それぞれの文書を文書種別ごとに整理し、上記は論理的な分類として利用するのがよいでしょう。

## **15. 最終的な推奨アーキテクチャ**

ここまでの調査・比較を踏まえ、私が推奨する構成をまとめます。



推奨方針

**Git中心・標準準拠・DAGベース・階層型AI Agent Orchestrator**



# **AI Agent Orchestrator**

全体システム構成

**Human Control**

要件・指示・承認・監督

**Master Orchestrator**

全体統括・タスク分解・計画・Agent割り当て

Task Manager

Agent Scheduler

Workflow Engine

Policy Engine

**Specialized Agent Teams**

**Planning Team**

計画・分析

**Development Team**

設計・実装

**QA Team**

テスト・検証

**Review Team**

レビュー・監査

**Integration Team**

統合・マージ

**Documentation Team**

文書・成果物

**Agent Execution Infrastructure**

Agent SDK / Runtime

Git Worktree

Docker Sandbox

MCP / A2A

**Shared Infrastructure**

PostgreSQL / Event Store / Artifact Repository / OpenTelemetry / Security / Audit

### **私が特に推奨する10のルール**

| No. | 推奨ルール                          |
| --- | ------------------------------ |
| 1   | Orchestratorが全タスクの状態を一元管理する    |
| 2   | AgentとTaskを独立して管理する            |
| 3   | タスク依存関係はDAGで管理する               |
| 4   | AIの判断とシステムの強制ルールを分離する          |
| 5   | Agentごとに独立したGit Worktreeを割り当てる |
| 6   | 実装・レビュー・テストを別の役割に分ける           |
| 7   | 品質ゲートを通過するまで統合しない              |
| 8   | すべての実行を記録し、再開可能にする             |
| 9   | Agentの権限・実行時間・費用を制限する          |
| 10  | 開発標準をOrchestratorの実行ルールに反映する   |

## **16. 技術選定の最終判断**

私なら、次の順番で開発します。

| 優先度 | 技術・仕組み            | 採用方針               |
| --- | ----------------- | ------------------ |
| 1   | Python / FastAPI  | 初期採用               |
| 2   | PostgreSQL        | 初期採用               |
| 3   | LangGraph         | 中心的な制御基盤の候補        |
| 4   | OpenAI Agents SDK | Agent実行基盤の候補       |
| 5   | Git Worktree      | 初期必須               |
| 6   | Docker            | 初期必須               |
| 7   | OpenTelemetry     | 初期採用               |
| 8   | MCP               | 初期から接続設計           |
| 9   | Temporal          | 長時間実行が必要になった段階     |
| 10  | A2A               | 外部Agent連携が必要になった段階 |

LangGraphとAgents SDKについては、まず小規模なPoCを作り、同じ開発タスクで比較することを推奨します。

評価指標は次のとおりです。

- タスク実行成功率
- 並列実行の制御性
- 状態保存・再開の容易さ
- Agent追加の容易さ
- Gitとの統合のしやすさ
- テスト・レビュー工程との連携
- 実装・保守コスト

最初から技術を固定するより、実際の開発タスクで評価して決定する方が安全です。

## **17. 参考にすべき公式情報・一次資料**

今回の調査で特に重要と考える資料をまとめます。

### **OpenAI**

- [Building agents](https://developers.openai.com/tracks/building-agents?utm_source=chatgpt.com)
- [OpenAI Agents SDK](https://openai.github.io/openai-agents-python/?utm_source=chatgpt.com)
- [Agent orchestration and handoffs](https://developers.openai.com/api/docs/guides/agents/orchestration?site_locale=en\&utm_source=chatgpt.com)
- [Multi-agent](https://developers.openai.com/api/docs/guides/responses-multi-agent?site_locale=en\&utm_source=chatgpt.com)
- [Introducing the Codex app](https://openai.com/index/introducing-the-codex-app/?utm_source=chatgpt.com)

### **Anthropic**

- [Building Effective AI Agents](https://www.anthropic.com/research/building-effective-agents?guides=image-generation-social-good\&utm_source=chatgpt.com)
- [Building Effective AI Agents - Engineering](https://www.anthropic.com/engineering/building-effective-agents?slug=helpful-honest-harmless-ai\&utm_source=chatgpt.com)

### **Google**

- [Google ADK Workflow Agents](https://adk-labs.github.io/adk-docs/agents/workflow-agents/?utm_source=chatgpt.com)
- [Announcing the Agent2Agent Protocol](https://developers.googleblog.com/en/a2a-a-new-era-of-agent-interoperability/?utm_source=chatgpt.com)

### **Microsoft**

- [AutoGen AgentChat](https://microsoft.github.io/autogen/stable/user-guide/agentchat-user-guide/index.html?utm_source=chatgpt.com)
- [Selector Group Chat](https://microsoft.github.io/autogen/stable/user-guide/agentchat-user-guide/selector-group-chat.html?utm_source=chatgpt.com)
- [Semantic Kernel Agent Orchestration](https://learn.microsoft.com/semantic-kernel/frameworks/agent/agent-orchestration?utm_source=chatgpt.com)
- [AI Agent Orchestration Patterns](https://learn.microsoft.com/en-us/azure/architecture/ai-ml/guide/ai-agent-design-patterns?utm_source=chatgpt.com)

### **その他**

- [LangGraph](https://github.com/langchain-ai/docs/blob/main/src/oss/langgraph/overview.mdx?utm_source=chatgpt.com)
- [CrewAI Production Architecture](https://github.com/crewAIInc/crewAI/blob/main/docs/v1.15.0/en/concepts/production-architecture.mdx?utm_source=chatgpt.com)
- [Temporal Durable Execution](https://docs.temporal.io/durable-execution?utm_source=chatgpt.com)
- [MCP Architecture](https://github.com/modelcontextprotocol/modelcontextprotocol/blob/main/docs/docs/2026-07-28/learn/architecture.mdx?utm_source=chatgpt.com)
- [OpenTelemetry GenAI Agent Conventions](https://github.com/open-telemetry/semantic-conventions-genai/blob/main/docs/gen-ai/gen-ai-agent-spans.md?utm_source=chatgpt.com)
- [OpenHands Agent Canvas](https://github.com/OpenHands/docs/blob/main/openhands/usage/agent-canvas/overview.mdx?utm_source=chatgpt.com)

※公式資料は随時更新されます。特にベータ機能、実験的機能、旧バージョンのWorkflow APIなどは、実装着手時に現行の対応状況を確認してください。

# **18. 最終結論**

私が最もおすすめするのは、**AI Agent Orchestratorを、ソフトウェア開発標準規約を実行するための独立したプラットフォームとして構築すること**です。

単なる複数Agentの起動ツールにしないことが重要です。

最終的には、次のような状態を目指すべきです。

## **目指す開発環境**

[Hierarchical Multi-Agent Workflow: Visual Tree-Based Agent Orchestration in Codex App - Deprecations - OpenAI Developer Community](https://images.openai.com/static-rsc-4/NKu8UsgMJPKMnquqWmu6ySrRButkVftvhdndH5Yz-i-UtBdfvjTPOzoUnZDEitLvZg3-8ziJKB_Oalq5PCT0z0T7hfPaBfLyMvqu6CdXMdsINcV3h2kKQCahN6VdQRd4atmbQhXmUlxoMZjpQmhaxUPnp8B2hccmSHgWJNNPIT0?purpose=inline)

[community.openai.com](https://community.openai.com/t/hierarchical-multi-agent-workflow-visual-tree-based-agent-orchestration-in-codex-app/1401395?utm_source=chatgpt.com)

**人間が開発目的を指示するだけで、**

1. 開発標準に基づいて工程を決定する。
2. 必要なタスクを自動的に分解する。
3. 最適な専門Agentを割り当てる。
4. 複数Agentが独立して並列開発する。
5. 自動でレビュー・テストを実施する。
6. 品質基準を満たした成果物を統合する。
7. 開発状況・品質・費用を可視化する。
8. 必要な箇所だけ人間が承認する。
   ## **Human-Governed Autonomous Software Development**
   人間が統制し、AI Agentが協調して開発する仕組み

そして、開発順序としては次の3つを最優先にするべきです。

1. **AI Agent Orchestrator Architecture Standard** — Orchestratorの責任範囲・構造・設計原則
2. **AI Agent Execution & Coordination Standard** — Agentの役割・タスク・並列実行・通信・状態管理
3. **Git-Based Parallel Development Standard** — Worktree・ブランチ・レビュー・テスト・統合・競合管理

この3つを定義してから、実装技術を確定するのがよいと思います。

特に、現在のソフトウェア開発標準規約にある工程マスタ、Process ID、成果物カタログ、品質ゲートと連携させれば、単なるAI開発支援ツールを超えた、**標準準拠型の自律的ソフトウェア開発プラットフォーム**を実現できます。