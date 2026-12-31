# **GitHub Copilot 徹底デバッグ実践ガイドライン**

GitHub Copilotを徹底的にデバッグするためには、単にエラーを確認するだけでは不十分です。

**Copilotが何を認識し、どの指示を読み込み、どのモデル・ツールを使い、どのように判断し、どのファイルを変更し、どこで失敗したのかを追跡できる仕組み**を構築する必要があります。

特に、GitHub Copilot Agent、Copilot CLI、カスタムAgent、Skills、MCP、リポジトリ内の指示ファイルを利用する場合は、通常のアプリケーション開発とは異なるデバッグ手法が必要です。

ここでは、次の2つを明確に区別して整理します。

1. **Copilot自体のデバッグ**：Copilotの動作、設定、指示、通信、Agent、ツール実行などの問題を調査する。
2. **Copilotを使ったデバッグ**：Copilotを活用して、開発対象アプリケーションの不具合を発見・分析・修正する。

両方を対象に、開発環境、内部動作、ログ、指示資材、実行プロセス、コード、テスト、品質保証まで体系的にまとめます。

# **1. デバッグの全体像**

## **1.1 デバッグ対象の分類**

まず、GitHub Copilotの問題を以下の10領域に分類します。

| No. | デバッグ領域                 | 主な調査対象                              |
| --- | ---------------------- | ----------------------------------- |
| 1   | Environment            | OS、IDE、拡張機能、CLI、バージョン               |
| 2   | Authentication         | GitHub認証、アカウント、ライセンス、権限             |
| 3   | Connectivity           | DNS、Proxy、Firewall、TLS、通信           |
| 4   | Configuration          | Copilot設定、モデル、Agent設定               |
| 5   | Instructions           | AGENTS.md、copilot-instructions.mdなど |
| 6   | Context                | 読み込んだファイル、会話履歴、コンテキスト               |
| 7   | Agent Execution        | Agent、Task、Subagent、実行フロー           |
| 8   | Tools Integration      | Terminal、MCP、Skills、外部ツール           |
| 9   | Code Generation        | 生成コード、変更差分、修正内容                     |
| 10  | Quality & Verification | テスト、ビルド、静的解析、再現性                    |

重要なのは、問題が発生したときに、いきなりプロンプトを変更しないことです。

例えば、Copilotが誤ったコードを生成した場合でも、原因は次のように異なります。

- 指示ファイルが読み込まれていない。
- 古い指示ファイルが優先されている。
- 必要なソースコードを参照していない。
- コンテキストが不足している。
- Agentが誤ったツールを使用した。
- ツールの実行結果を正しく解釈していない。
- 生成コードそのものに論理的な誤りがある。

原因を分類してから調査することが重要です。

## **1.2 デバッグの基本フロー**

**1. Problem Detection**

問題の検出・現象の記録

**2. Reproduction**

再現条件・入力・環境の固定

**3. Evidence Collection**

ログ・指示・コンテキスト・実行履歴の収集

**4. Root Cause Analysis**

原因の特定・仮説の検証

**5. Fix**

設定・指示・コード・環境の修正

**6. Verification**

再実行・テスト・回帰確認

**7. Prevention**

再発防止・指示資材・テストの改善

この7段階を標準デバッグプロセスとして採用することを推奨します。

# **2. GitHub Copilot自体のデバッグ**

## **2.1 VS Codeのログを取得する**

まず、最も基本的かつ重要な方法です。

GitHub公式ドキュメントにも、Copilotのログ取得とデバッグモードが説明されています。

対象となるログは次の2つです。

- GitHub Copilot
- GitHub Copilot Chat

### **手順**

1. VS Codeを起動する。
2. `Ctrl + Shift + P` を押す。
3. `Developer: Set Log Level` を実行する。
4. GitHub Copilotを選択する。
5. ログレベルを `Trace` に変更する。
6. GitHub Copilot Chatについても同様に設定する。
7. 問題を再現する。
8. Outputパネルを開く。
9. `GitHub Copilot` と `GitHub Copilot Chat` のログを確認する。

![A Look Inside the GitHub Copilot System Prompt](images/2QPryUemDVsowXn9fNHlsSTlxsFVGsa88vDiSsC2d2-mfm8eTywS4Wn-EUKzAENxzWk8BArR_q1Szdulpk0J-xN37M8kA5x2S2NjgFYlg7yinF9tcms69eransea0jNOH.jpg)

[linkedin.com](https://www.linkedin.com/pulse/look-inside-github-copilot-system-prompt-jerome-lacube-ijs0e?utm_source=chatgpt.com)

確認すべき情報は次のとおりです。

| 確認対象           | 調査内容          |
| -------------- | ------------- |
| Authentication | 認証エラー         |
| Request        | リクエストの失敗      |
| Response       | 応答エラー         |
| Network        | 通信エラー         |
| Timeout        | タイムアウト        |
| Extension      | 拡張機能の例外       |
| Chat           | チャット処理のエラー    |
| Agent          | Agent実行関連のエラー |

**注意：** Traceは大量のログを生成するため、問題を再現するときだけ有効にし、調査後は元のログレベルに戻します。

公式資料：[GitHub Copilotのログ表示・デバッグモード](https://docs.github.com/ja/copilot/how-tos/troubleshoot-copilot/view-logs?utm_source=chatgpt.com)

## **2.2 Developer Toolsによるデバッグ**

通常のログにエラーが出ない場合は、VS Codeの内部開発者ツールを確認します。

手順：

1. `Ctrl + Shift + P`
2. `Developer: Toggle Developer Tools`
3. `Console` を選択
4. Error / Warningを確認

![Webview API | Visual Studio Code Extension API](images/TesvX7g0V2okFmN0J_cKPP8tYni7jisBx0JgJFZLBtSKLqzLRBJZ2_PJs83f_--rDrhbH05DpH84p8GmSKuJ3SH_pdWueGZS43w1vXbTvktnEq2kk0VcTvnF8P08GzyYTOnrb.jpg)

[code.visualstudio.com](https://code.visualstudio.com/api/extension-guides/webview?source=post_page---------------------------\&utm_source=chatgpt.com)

ここでは、以下を確認します。

- JavaScript例外
- 拡張機能の初期化エラー
- WebView関連エラー
- 内部メッセージ処理エラー
- UI描画エラー

Copilot Chatの画面が開かない、ボタンが反応しない、表示が壊れるといった問題に有効です。

## **2.3 Chat Diagnostics**

ネットワークや通信関連の問題では、次のコマンドを利用します。

```plaintext
GitHub Copilot: Chat Diagnostics
```

確認する項目：

- Copilotサービスへの接続可否
- 必要なサービスへの到達性
- ネットワーク関連の問題
- ProxyやFirewallに関連する問題

診断結果に失敗がなければ、少なくとも診断対象となった接続は確認できています。ただし、すべての通信経路が正常であることを保証するものではありません。

## **2.4 Agent Debug Panel**

Agentを利用する場合は、通常のログに加えてAgentの実行イベントを追跡します。

Agent Debug Panelは、AgentとSubagentの実行状況を時系列で調査するための機能です。

特に以下の問題に有効です。

- Agentが期待した順序で動作しない。
- Subagentが呼び出されない。
- Toolが実行されない。
- Agent間の処理連携が失敗する。
- 想定外の処理が実行される。

GitHub公式資料では、Agent Debug Panelとファイルログの有効化方法も説明されています。利用可能な機能やプレビュー条件には注意してください。

[image](https://www.google.com/s2/favicons?domain=https://docs.github.com\&sz=32)

GitHub Docs+1



## **2.5 Agent Debug Logs：最も重要な調査機能**

Agentの動作を詳細に調べる場合、Agent Debug Logsを優先的に利用します。

VS Codeの現行ドキュメントでは、次の診断機能が説明されています。

**Agent Debug Logsの主なビュー**

**Logs View**

イベントの発生順序、ツール呼び出し、失敗箇所

**Summary View**

実行時間、トークン使用量、エラー

**Agent Flow Chart**

Agent / Subagent間の実行フロー

**Chat Debug View**

モデルに渡された指示、コンテキスト、Tool定義、応答

**Cache Explorer**

リクエスト間のPrompt Cacheの再利用状況

### **特に重要な調査ポイント**

**A. Instructionsの読み込み**

Agent Debug Logsで `Load Instructions` イベントを調べます。

例えば、以下のようなファイルが実際に読み込まれたかを確認します。

```plaintext
AGENTS.md
.github/copilot-instructions.md
.github/instructions/*.instructions.md
.github/agents/*.agent.md
```

ファイルがリポジトリに存在することと、実際にCopilotが読み込んだことは別問題です。

**B. Toolの実行順序**

例えば、次のような実行順序を確認します。

```plaintext
1. Read source file
2. Search related implementation
3. Analyze dependencies
4. Edit source file
5. Execute tests
6. Analyze test results
7. Report completion
```

期待した処理が実行されているか、また処理の順序が正しいかを検証します。

**C. Contextの内容**

Chat Debug Viewで以下を調べます。

- System Prompt
- User Prompt
- Custom Instructions
- Attached Files
- Retrieved Context
- Tool Definitions
- Tool Inputs
- Tool Outputs
- Model Response

これによって、Copilotが何を根拠に回答したかを検証できます。

**D. トラブルシューティング**

現行VS Codeには `/troubleshoot` によるセッションログ分析機能もあります。

例：

```plaintext
/troubleshoot which tool failed and what error did it return?
```

```plaintext
/troubleshoot
list all paths you tried to load customizations from
```

```plaintext
/troubleshoot
why did the agent make an unexpected file edit?
```

なお、Debug Logsはプレビュー機能を含み、ログ取得を有効にする前のイベントは遡って取得できません。また、VS Codeを再起動すると失われる診断情報もあります。問題が起きる前にログ取得を準備してください。

[image](https://www.google.com/s2/favicons?domain=https://code.visualstudio.com\&sz=32)

Visual Studio Code+2



公式資料：

- [Debug chat interactions](https://code.visualstudio.com/docs/agents/agent-troubleshooting/chat-debug-view?utm_source=chatgpt.com)
- [Debugging agent work](https://code.visualstudio.com/learn/foundations/debugging-and-whats-happening-behind-the-scenes?utm_source=chatgpt.com)

## **2.6 Copilot CLIのデバッグ**

Copilot CLIを利用する場合は、VS Codeとは別の調査方法があります。

### **重要なコマンド一覧**

| コマンド                       | 用途                |
| -------------------------- | ----------------- |
| `/session`                 | セッション情報・ログパス確認    |
| `/env`                     | 読み込まれた環境情報の確認     |
| `/context`                 | コンテキスト使用量の確認      |
| `/diagnose`                | セッションログの問題分析      |
| `/collect-debug-logs file` | ログをローカルに保存        |
| `/collect-debug-logs gist` | Secret Gistにログを保存 |
| `/diff`                    | 作業変更の確認           |
| `/lsp logs`                | LSPログの確認          |
| `/mcp list`                | MCPサーバーの確認        |
| `/mcp show`                | MCP設定の確認          |

特に重要なのは、次の3つです。

**1. 環境情報の確認**

```plaintext
/env
```

確認対象：

- Instructions
- MCP Servers
- Skills
- Agents
- Hooks
- Plugins
- LSPs
- Extensions

**2. セッションの診断**

```plaintext
/diagnose
```

特定の問題に絞る場合：

```plaintext
/diagnose
Investigate why the agent failed to execute the test command.
```

**3. デバッグログの収集**

```plaintext
/collect-debug-logs file
```

保存したログは、問題の再現条件とセットで管理します。

CLIのログは、標準では次の場所に保存されます。

```plaintext
~/.copilot/logs/
```

セッションごとにログファイルが作成されます。

Windowsの場合、通常のホームディレクトリ配下では次の場所に相当します。

```plaintext
%USERPROFILE%\.copilot\logs\
```

実際の保存先は `/session` で確認してください。

また、CLIの設定ファイルは次の場所にあります。

```plaintext
%USERPROFILE%\.copilot\
    settings.json
    copilot-instructions.md
    agents\
    instructions\
    skills\
    hooks\
    logs\
    session-state\
```

設定ファイルの構文エラーや認識されない設定項目も、CLIのProblemsから調査できます。

[image](https://www.google.com/s2/favicons?domain=https://docs.github.com\&sz=32)

GitHub Docs+2



公式資料：

- [Copilot CLI command reference](https://docs.github.com/en/copilot/reference/copilot-cli-reference/cli-command-reference?utm_source=chatgpt.com)
- [Copilot CLI configuration directory](https://docs.github.com/en/copilot/reference/copilot-cli-reference/cli-config-dir-reference?utm_source=chatgpt.com)

# **3. Instructions・Agent設定のデバッグ**

これは、特に重要な領域です。

Copilotの回答品質が悪い場合、モデルの性能だけでなく、指示資材の読み込み方や競合が原因になっていることがあります。

## **3.1 指示ファイルのデバッグ**

対象となる主なファイルを整理します。

| ファイル・配置                           | 目的                  |
| --------------------------------- | ------------------- |
| `AGENTS.md`                       | 共通Agent指示           |
| `CLAUDE.md`                       | Claude Code向け指示     |
| `GEMINI.md`                       | Gemini CLI向け指示      |
| `.github/copilot-instructions.md` | Copilot共通指示         |
| `.github/instructions/`           | パス別指示               |
| `.github/agents/`                 | CopilotカスタムAgent    |
| `.github/prompts/`                | 再利用可能なPrompt        |
| `.agents/skills/`                 | Skills              |
| `.github/hooks/`                  | 対応する環境でのAgent Hooks |

ここで重要なのは、**ファイルの存在・対応状況・実際の読み込みを別々に検証すること**です。

例えば、次のような問題があります。

| 問題              | デバッグ方法               |
| --------------- | -------------------- |
| AGENTS.mdが無視される | Load Instructionsを確認 |
| パス別指示が効かない      | 対象ファイルと適用パターンを確認     |
| 古い指示が使われる       | 読み込み元とファイル内容を確認      |
| 指示が競合する         | 全指示を比較               |
| Agent定義が使われない   | Agent定義の認識状況を確認      |
| Skillが呼ばれない     | Skillの検出・選択状況を確認     |

### **指示の優先順位に関する注意**

GitHub.comのCopilot Chatでは、個人指示、リポジトリ指示、組織指示などに優先順位が定義されています。

一方、VS CodeやCopilot CLIなどでは、適用される指示を組み合わせるものの、すべてのクライアントに共通する一般的な優先順位が定義されているわけではありません。

したがって、他のツールの優先順位をそのままCopilotに適用してはいけません。

[image](https://www.google.com/s2/favicons?domain=https://docs.github.com\&sz=32)

GitHub Docs+2



## **3.2 指示資材の競合を検出する**

例えば、次のような矛盾が存在するとします。

`AGENTS.md`

```plaintext
All changes must be implemented using Python.
```

`.github/copilot-instructions.md`

```plaintext
All application code must be implemented using C#.
```

この場合、どちらの指示が実際に適用されたのかを確認する必要があります。

推奨する調査方法：

1. 読み込まれた指示ファイルをすべて取得する。
2. 各ファイルのバージョンを確認する。
3. 同じ対象に対する異なる指示を抽出する。
4. 競合する指示を分類する。
5. 実際のAgentの動作と照合する。
6. 指示を修正する。
7. 同じ条件で再実行する。

## **3.3 指示資材のテストを作る**

指示ファイルもテスト対象として扱うべきです。

例えば、以下のようなテストを用意します。

| Test ID | 検証項目       | 期待結果      |
| ------- | ---------- | --------- |
| INS-001 | 共通指示の読み込み  | 読み込まれる    |
| INS-002 | パス別指示の読み込み | 対象ファイルに適用 |
| INS-003 | Agent定義の検出 | 選択可能      |
| INS-004 | Skillの検出   | 適切に利用     |
| INS-005 | 禁止事項の適用    | 禁止事項を遵守   |
| INS-006 | 指示の競合      | 競合が検出される  |
| INS-007 | 指示の変更反映    | 新しい内容が反映  |

特に、指示資材を変更した際には、過去に成功したテストも再実行します。

## **3.4 SSOTによる指示管理**

複数のAI開発ツールを利用する場合は、指示をツールごとに独立管理するより、共通のSingle Source of Truthを持たせる方が管理しやすくなります。

推奨構成：

```plaintext
.ai/
    instructions/
        common/
        development/
        testing/
        security/
    agents/
    prompts/
    schemas/
    tests/
        instruction-tests/
        agent-tests/
        tool-tests/

.github/
    copilot-instructions.md
    instructions/
    agents/
    prompts/
    skills/
```

役割は次のように分離します。

| レイヤー             | 役割              |
| ---------------- | --------------- |
| SSOT             | 共通の指示・ルールを管理    |
| Tool Adapter     | Copilotなどの形式に変換 |
| Generated Assets | 各ツールで使用する資材     |
| Validation       | 生成物と元データの整合性検証  |
| Runtime Debug    | 実際の読み込み状況を検証    |

これは、これまで検討してきた共通AI指示資材の管理方式と整合します。

ただし、生成物が存在することだけでは不十分です。必ず実行時の読み込みログと照合してください。

# **4. Agent・Subagent・Toolのデバッグ**

## **4.1 Agentの実行フローを追跡する**

Agentの実行は、以下のような流れで分析します。

**User Request**

**Main Agent**

Task analysis / Planning

**Subagent A**

Code Analysis

**Subagent B**

Test Analysis

**Tool Execution**

Terminal / MCP / Files / LSP

**Result Collection & Verification**

**Final Response**

各段階で以下を記録します。

- 開始時刻
- 終了時刻
- Agent ID
- Session ID
- Parent Agent ID
- 実行したTask
- 使用したTool
- Tool Input
- Tool Output
- 成功・失敗
- エラー情報
- 再試行回数

これにより、単なる「Agentが失敗した」という現象を、どの段階で失敗したかに分解できます。

## **4.2 MCPのデバッグ**

MCPは、Agentと外部ツールを接続する重要な仕組みです。

確認すべき項目：

| 分類             | 確認事項           |
| -------------- | -------------- |
| Configuration  | MCP設定ファイル      |
| Server         | サーバーの起動状態      |
| Transport      | STDIO / HTTPなど |
| Authentication | 認証・認可          |
| Discovery      | Toolの検出        |
| Invocation     | Toolの呼び出し      |
| Input          | 入力パラメータ        |
| Output         | 戻り値            |
| Timeout        | タイムアウト         |
| Error          | 例外・通信障害        |

Copilot CLIの場合は次のコマンドを使用します。

```plaintext
/mcp list
/mcp show
```

VS Codeの場合は次のコマンドも利用できます。

```plaintext
MCP: List Servers
```

サーバーを選択し、ステータス、Show Output、エラー内容を確認します。

VS Codeでは、MCPサーバーの再起動も可能です。

[image](https://www.google.com/s2/favicons?domain=https://docs.github.com\&sz=32)

GitHub Docs+1



## **4.3 Hooksのデバッグ**

Hooksを使う場合は、次の問題を調べます。

- Hookが発火しない。
- Hookの条件が間違っている。
- Hookの実行ファイルが見つからない。
- PowerShellやPythonの実行に失敗する。
- 終了コードが正しく返されない。
- 標準出力・標準エラーの扱いが間違っている。
- HookがAgentの処理を妨害している。

推奨するログ形式：

```json
{
  "event": "hook.execution",
  "hook_name": "pre-tool-validation",
  "session_id": "session-001",
  "started_at": "2026-12-30T12:00:00Z",
  "completed_at": "2026-12-30T12:00:01Z",
  "exit_code": 0,
  "status": "SUCCESS"
}
```

これは独自に設計するログ形式の例です。Copilot標準のログ形式ではありません。

## **4.4 Agentの失敗原因分類**

| エラー分類                  | 代表的な原因       |
| ---------------------- | ------------ |
| AGENT_NOT_FOUND        | Agent定義の検出失敗 |
| INSTRUCTION_NOT_LOADED | 指示の未読込       |
| CONTEXT_MISSING        | 必要情報の不足      |
| TOOL_NOT_FOUND         | Tool未検出      |
| TOOL_EXECUTION_FAILED  | Tool実行失敗     |
| MCP_CONNECTION_FAILED  | MCP接続失敗      |
| AUTHENTICATION_FAILED  | 認証失敗         |
| TIMEOUT                | 処理時間超過       |
| MODEL_ERROR            | モデル応答の問題     |
| PERMISSION_DENIED      | 権限不足         |
| OUTPUT_INVALID         | 期待する出力形式に不適合 |
| VERIFICATION_FAILED    | テスト・検証失敗     |

この分類は、独自の運用・分析用に定義することを推奨します。

# **5. ネットワーク・認証・環境のデバッグ**

## **5.1 ネットワーク**

Copilotが正常に動作しない場合、ネットワークの問題を切り分けます。

主な調査対象：

- DNS
- Proxy
- Firewall
- TLS
- SSL Certificate
- HTTPS
- WebSocketなどの通信
- GitHubサービスへの接続

最初に以下を確認します。

```powershell
$env:HTTP_PROXY
$env:HTTPS_PROXY
$env:NO_PROXY
```

WindowsのProxy設定も確認します。

```powershell
netsh winhttp show proxy
```

ただし、WinHTTPの設定とVS Code/Electronの通信設定は同一とは限りません。

### **調査手順**

1. CopilotのChat Diagnosticsを実行する。
2. Reachabilityの結果を確認する。
3. Proxyの設定を確認する。
4. Firewallの許可設定を確認する。
5. 証明書の信頼関係を確認する。
6. Traceログを取得する。
7. 同じ条件で再接続する。

会社のネットワークなどでは、GitHubが指定する接続先を許可リストに登録する必要がある場合があります。

公式資料：

- [GitHub CopilotのFirewall設定](https://docs.github.com/en/copilot/how-tos/troubleshoot-copilot/troubleshoot-firewall-settings?utm_source=chatgpt.com)
- [Copilotのネットワーク診断](https://docs.github.com/en/copilot/how-tos/troubleshoot-copilot/view-logs?utm_source=chatgpt.com)

## **5.2 認証・権限**

次の項目を確認します。

| 確認項目                  | 内容           |
| --------------------- | ------------ |
| GitHub Account        | ログインアカウント    |
| Subscription          | Copilotの利用資格 |
| Organization          | 所属組織         |
| Policy                | 組織の利用ポリシー    |
| Feature Availability  | 機能の利用可否      |
| Repository Permission | リポジトリの権限     |
| Tool Permission       | Agentの操作権限   |

特に、同じGitHubアカウントでも、IDEとCLIの認証状態が異なる可能性があります。

## **5.3 環境情報の記録**

問題を再現する際には、次の環境情報を保存します。

```plaintext
OS:
Windows Version:
VS Code Version:
GitHub Copilot Extension Version:
GitHub Copilot Chat Extension Version:
Copilot CLI Version:
Git Version:
Python Version:
Node.js Version:
.NET SDK Version:
Repository:
Git Branch:
Git Commit SHA:
Model:
Agent:
```

重要なのは、問題が発生したときの環境を固定することです。

例えば、拡張機能の更新前後で問題が変わった場合、バージョンを記録していなければ比較が難しくなります。

# **6. Copilotを利用したアプリケーションのデバッグ**

ここからは、Copilot自体ではなく、Copilotを利用して開発対象のプログラムをデバッグする方法です。

## **6.1 基本的なデバッグ手法**

Copilotに単純に「バグを修正してください」と依頼するのではなく、以下の順序で作業させます。

1. 不具合の再現条件を調査する。
2. 期待結果と実際の結果を比較する。
3. 関連ソースコードを特定する。
4. 呼び出し関係を調査する。
5. データの流れを調査する。
6. 原因仮説を立てる。
7. 仮説をテストで検証する。
8. 修正案を作成する。
9. 修正後のテストを実行する。
10. 回帰テストを実行する。

## **6.2 VS Code DebuggerとCopilotの連携**

これは非常に有効な方法です。

VS Codeでは、実行中のデバッグセッションをCopilot Chatのコンテキストとして追加できます。

例えば、ブレークポイントで停止した状態で、次の情報を追加できます。

- Call Stack
- Variables
- Scopes
- Watch Expressions
- Evaluated Expressions
- Debug Consoleの直近の出力

![Debugging with PlatformIO: Part 1. Back to the Basics | PlatformIO Labs](images/7Jer-nxH5o_GzET4bkolCk6U2sFpCyzd2KBROsfsJkC8hhh-pCAxwh9--kXvtaBrkSEyEwN_Yn4OhMq3-J-v0jlTopnE9vJea8WQTwmShZbUAGTNMYd2v1DbgWPjo5QKkkobC.jpg)

[piolabs.com](https://piolabs.com/blog/insights/debugging-introduction.html?utm_source=chatgpt.com)

### **実際の手順**

1. VS Codeでアプリケーションをデバッグ実行する。
2. ブレークポイントを設定する。
3. 問題が発生する箇所で停止する。
4. Chat Viewを開く。
5. `Add Context (+)` を選択する。
6. `Debug Session` を追加する。
7. 必要に応じて変数やCall Stackを追加する。
8. Copilotに原因分析を依頼する。

例えば、次のように依頼します。

```plaintext
添付したDebug Sessionを分析してください。

以下を実施してください。

1. Call Stackを解析する。
2. 関連する変数の値を確認する。
3. 期待する状態と実際の状態を比較する。
4. 異常が発生した箇所を特定する。
5. 原因仮説を3つ以内で提示する。
6. 仮説を検証するための追加調査方法を提示する。

まだソースコードを変更しないでください。
```

なお、添付されるDebug Sessionは、その時点の状態のスナップショットです。Copilotがリアルタイムにデバッガーを操作する機能とは異なります。

また、変数やコンソールには認証情報などが含まれる可能性があるため、送信前に確認してください。

[image](https://www.google.com/s2/favicons?domain=https://code.visualstudio.com\&sz=32)

Visual Studio Code+1



## **6.3 テスト結果からのデバッグ**

テスト失敗をCopilotに渡す方法も有効です。

例えば：

```plaintext
以下のテスト失敗を分析してください。

1. 失敗したテストを特定する。
2. ExpectedとActualを比較する。
3. 失敗したAssertionを特定する。
4. 関連する実装コードを調査する。
5. 原因を特定する。
6. 最小限の修正を提案する。
7. 修正後に関連テストを実行する。

原因が確定するまではコードを変更しないでください。
```

VS CodeではTest Explorerのテスト結果をChatに追加する方法も用意されています。失敗テストの情報をそのままコンテキストに渡せるため、エラーの転記ミスを減らせます。

[image](https://www.google.com/s2/favicons?domain=https://code.visualstudio.com\&sz=32)

Visual Studio Code



## **6.4 アプリケーションのデバッグ対象**

| 分野           | 調査内容               |
| ------------ | ------------------ |
| Functional   | 業務ロジック             |
| Control Flow | 条件分岐・ループ           |
| Data Flow    | データの受け渡し           |
| Call Graph   | 呼び出し関係             |
| API          | Request / Response |
| Database     | SQL・CRUD・トランザクション  |
| UI           | 画面遷移・イベント          |
| Async        | 非同期処理              |
| Concurrency  | 排他・競合              |
| Memory       | メモリリーク             |
| Performance  | 処理時間・ボトルネック        |
| Security     | 認証・認可・入力検証         |

# **7. Copilotを使った効果的なデバッグプロンプト**

プロンプトは、調査・分析・修正・検証の4段階に分けることを推奨します。

## **7.1 調査専用プロンプト**

# Debug Investigation

あなたはシニアソフトウェアデバッグエンジニアです。

対象の不具合について、原因を特定するための調査を実施してください。

## 制約

- 調査段階ではソースコードを変更しない。
- 推測と確認済み事実を明確に区別する。
- 根拠となるファイル・行番号を示す。
- 不明な点を勝手に補完しない。

## 調査項目

1. 不具合の再現条件
2. 期待結果と実際の結果
3. 関連ファイルとメソッド
4. 呼び出し関係
5. データフロー
6. Control Flow
7. 例外・エラー情報
8. 原因候補
9. 原因候補ごとの根拠
10. 追加調査・検証方法

## 出力

- Confirmed Facts
- Observations
- Root Cause Candidates
- Evidence
- Recommended Verification
- Investigation Conclusion

調査結果を提示し、修正は実行しないでください。

## **7.2 原因分析専用プロンプト**

# Root Cause Analysis

調査済みの情報を基に、根本原因分析を実施してください。

## 分析方法

1. 発生事象を明確にする。
2. 発生条件を整理する。
3. 原因と結果の因果関係を整理する。
4. 原因候補を比較する。
5. 各候補を証拠に基づいて評価する。
6. 根本原因と直接原因を区別する。
7. 他の機能への影響を調査する。

## 出力

- Problem Statement
- Direct Cause
- Root Cause
- Contributing Factors
- Evidence
- Impact Analysis
- Verification Plan

根本原因が確定できない場合は、その旨を明示してください。

## **7.3 修正専用プロンプト**

# Bug Fix Implementation

確定した根本原因に基づいて、不具合を修正してください。

## 修正ルール

1. 原因に直接対応する最小限の変更とする。
2. 既存アーキテクチャを尊重する。
3. 既存APIとの互換性を確認する。
4. 既存テストを壊さない。
5. 必要な回帰テストを追加する。
6. 無関係なリファクタリングを行わない。
7. 変更箇所と理由を明確にする。

## 実施内容

- 修正対象の特定
- 修正内容の説明
- ソースコード変更
- テスト追加
- テスト実行
- 差分確認

## 出力

- Root Cause
- Changed Files
- Changes
- Test Results
- Remaining Risks

テストに失敗した場合、成功したと報告しないでください。

## **7.4 修正後のレビュー専用プロンプト**

# Bug Fix Verification Review

不具合修正の品質を独立した視点で検証してください。

## 確認項目

1. 根本原因に対応した修正か。
2. 修正範囲は適切か。
3. 新しい不具合を発生させていないか。
4. 回帰テストは十分か。
5. エッジケースを考慮しているか。
6. エラー処理は適切か。
7. セキュリティ上の問題はないか。
8. 既存仕様との整合性はあるか。

## 出力

- Review Findings
- Critical Issues
- Major Issues
- Minor Issues
- Test Coverage Gaps
- Final Assessment

コードの変更は行わず、レビュー結果のみを報告してください。

# **8. デバッグの高度化・自動化**

ここからは、継続的にCopilotの品質を改善するための仕組みです。

## **8.1 デバッグログの統一**

VS Code、Copilot CLI、MCP、Hooksなどのログを、共通の形式で管理することを推奨します。

例えば、次のようなJSONL形式です。

```json
{
  "timestamp": "2026-12-30T12:00:00Z",
  "session_id": "session-001",
  "trace_id": "trace-001",
  "event_id": "event-001",
  "component": "AGENT",
  "event_type": "TOOL_EXECUTION",
  "agent_id": "debug-agent",
  "tool_name": "terminal",
  "status": "SUCCESS",
  "duration_ms": 1200,
  "error_code": null
}
```

これは独自の統合ログ仕様です。Copilotの各ログをこの形式で直接出力できるという意味ではありません。

各環境のログを収集し、必要に応じて共通形式に変換します。

## **8.2 Traceabilityの確保**

デバッグで特に重要なのは、処理の追跡可能性です。

次の関係を記録します。

```plaintext
User Request
    |
    +-- Session
          |
          +-- Agent
          |     |
          |     +-- Task
          |           |
          |           +-- Tool Call
          |           |      |
          |           |      +-- Tool Result
          |           |
          |           +-- File Changes
          |
          +-- Test Execution
          |       |
          |       +-- Test Results
          |
          +-- Final Response
```

推奨する識別子：

| ID             | 用途       |
| -------------- | -------- |
| Session ID     | 会話・実行単位  |
| Request ID     | ユーザー要求   |
| Trace ID       | 一連の処理    |
| Agent ID       | Agent識別  |
| Task ID        | Task識別   |
| Tool Call ID   | Tool呼び出し |
| File Change ID | ファイル変更   |
| Test Run ID    | テスト実行    |

これにより、最終的な回答から、その根拠となる実行履歴まで追跡できるようになります。

## **8.3 デバッグの自動テスト**

Copilotの設定や指示資材を変更するたびに、人間が毎回すべてを確認するのは非効率です。

次のようなテストを自動化すると効果的です。

| テスト分類           | テスト例        |
| --------------- | ----------- |
| Environment     | 必須環境の確認     |
| Instructions    | 指示ファイルの検出   |
| Agent           | Agent定義の検出  |
| Skills          | Skillの認識    |
| MCP             | サーバー接続      |
| Tools           | Tool実行      |
| Context         | 必要ファイルの参照   |
| Code Generation | 出力形式の検証     |
| Testing         | テスト実行       |
| Regression      | 過去の不具合の再発確認 |

なお、LLMの応答は非決定的なので、生成文章の完全一致ではなく、必須条件・成果物・テスト結果などを検証する設計が適しています。

## **8.4 モデル変更時の比較**

モデルを変更したときは、同一のテストケースで比較します。

| 評価項目                   | 評価方法      |
| ---------------------- | --------- |
| Accuracy               | 正解率       |
| Completeness           | 必要情報の網羅率  |
| Instruction Compliance | 指示遵守率     |
| Tool Selection         | 適切なTool選択 |
| Tool Execution         | 正常実行率     |
| Test Success           | テスト成功率    |
| Hallucination          | 根拠のない情報   |
| Cost                   | 利用コスト     |
| Latency                | 処理時間      |

モデルの変更によって、既存のAgentや指示が意図しない動作をする可能性もあるため、回帰テストを実施します。

# **9. よくある問題と具体的な対処方法**

| 症状            | 最初に調べる場所                 | 対処               |
| ------------- | ------------------------ | ---------------- |
| Copilotが起動しない | Extension Log            | 拡張機能・環境確認        |
| ログインできない      | Authentication           | GitHub認証確認       |
| 応答が返らない       | Trace / Chat Diagnostics | 通信・Timeout確認     |
| 応答が遅い         | Summary                  | 時間・Context確認     |
| 指示を無視する       | Agent Debug Logs         | Instructions確認   |
| 古い情報を参照する     | Chat Debug View          | Context・ファイル確認   |
| Agentが違う      | Agent設定・実行ログ             | Agent選択確認        |
| Toolを使わない     | Agent Debug Logs         | Tool定義・権限確認      |
| MCPが動かない      | MCP Output               | 接続・認証確認          |
| ファイル変更が不適切    | Logs / Diff              | 指示・Context確認     |
| テストが実行されない    | Tool Execution           | Terminal権限・実行環境  |
| テストが失敗する      | Test Results             | 実装・テスト条件確認       |
| 回答品質が低い       | Chat Debug View          | Prompt・Context確認 |
| 同じ問題が再発する     | Regression Tests         | 再発防止テスト追加        |

## **9.1 切り分けの原則**

原因を特定するときは、複数の条件を同時に変更しないでください。

例えば、指示ファイルを修正し、モデルを変更し、MCP設定も変更すると、どの変更が効果を発揮したのか分からなくなります。

以下の方法を推奨します。

1. 問題を再現する。
2. ログを保存する。
3. 原因仮説を立てる。
4. 変更する条件を1つに限定する。
5. 同じ条件で再実行する。
6. 結果を比較する。
7. 改善しなければ元に戻す。

# **10. 実践用デバッグチェックリスト**

以下は、実際の開発で利用するためのチェックリストです。

**デバッグ実施状況**

# **0/30**

**A. Environment**

OS・IDE・Copilotのバージョンを記録した

GitHubアカウントと利用資格を確認した

拡張機能の状態を確認した

作業リポジトリとCommit SHAを記録した

**B. Authentication & Connectivity**

GitHub認証を確認した

Proxy・Firewallを確認した

Chat Diagnosticsを取得した

必要な通信先への到達性を確認した

**C. Instructions & Context**

AGENTS.mdの読み込みを確認した

.github/copilot-instructions.mdの読み込みを確認した

パス別指示の適用を確認した

Agent・Skill定義を確認した

指示の競合を確認した

必要なソースコードがContextに存在することを確認した

**D. Agent & Tools**

Agentの選択を確認した

Agentの実行フローを確認した

Toolの呼び出し履歴を確認した

MCPの接続・実行結果を確認した

Hooksの実行結果を確認した

**E. Application Debugging**

不具合の再現条件を記録した

Call Stackを確認した

変数・データフローを確認した

根本原因を特定した

修正範囲を確認した

**F. Verification**

修正前のテスト結果を保存した

修正後のテストを実行した

回帰テストを実施した

変更差分をレビューした

デバッグログを保存した

再発防止策を追加した

0% 完了

リセット

# **11. 推奨するデバッグ管理資材**

継続的な運用を考えると、デバッグの手順・設定・テストをリポジトリで管理するのがよいです。

例えば、次の構成を提案します。

```plaintext
.ai/
    debugging/
        README.md

        guidelines/
            debugging-overview.md
            copilot-debugging-guideline.md
            agent-debugging-guideline.md
            instruction-debugging-guideline.md
            mcp-debugging-guideline.md
            application-debugging-guideline.md

        prompts/
            debug-investigation.prompt.md
            root-cause-analysis.prompt.md
            bug-fix.prompt.md
            bug-fix-review.prompt.md

        schemas/
            debug-event.schema.json
            debug-session.schema.json
            debug-result.schema.json

        tests/
            instruction-tests/
            agent-tests/
            tool-tests/
            regression-tests/

        templates/
            bug-report.md
            debug-report.md
            root-cause-report.md
            regression-test-report.md

        logs/
            README.md
```

### **各資材の役割**

| 資材                                 | 役割             |
| ---------------------------------- | -------------- |
| debugging-overview\.md             | 全体方針           |
| copilot-debugging-guideline.md     | Copilot自体の診断   |
| agent-debugging-guideline.md       | Agent実行の診断     |
| instruction-debugging-guideline.md | 指示資材の診断        |
| mcp-debugging-guideline.md         | MCP・Toolの診断    |
| application-debugging-guideline.md | アプリケーションの不具合調査 |
| debug-event.schema.json            | ログ形式の検証        |
| debug-session.schema.json          | セッション記録        |
| debug-result.schema.json           | 診断結果           |
| regression-tests                   | 再発防止           |

なお、実際のログや認証情報をGitにコミットすることは避け、`.gitignore`などで管理対象から除外してください。

# **12. 参考資料・公式ドキュメント**

今回の調査で特に重要な公式資料を整理します。

## **GitHub公式**

[image](https://www.google.com/s2/favicons?domain=https://docs.github.com\&sz=32)

**GitHub Documentation**

1. [Viewing logs for GitHub Copilot](https://docs.github.com/ja/copilot/how-tos/troubleshoot-copilot/view-logs?utm_source=chatgpt.com)
2. [Custom instructions for GitHub Copilot](https://docs.github.com/en/copilot/concepts/prompting-and-context/custom-instructions?utm_source=chatgpt.com)
3. [Adding repository custom instructions](https://docs.github.com/en/copilot/how-tos/copilot-on-github/customize-copilot/add-custom-instructions/add-repository-instructions?tool=visualstudio\&utm_source=chatgpt.com)
4. [GitHub Copilot CLI command reference](https://docs.github.com/en/copilot/reference/copilot-cli-reference/cli-command-reference?utm_source=chatgpt.com)
5. [GitHub Copilot CLI configuration directory](https://docs.github.com/en/copilot/reference/copilot-cli-reference/cli-config-dir-reference?utm_source=chatgpt.com)
6. [Troubleshooting firewall settings](https://docs.github.com/en/copilot/how-tos/troubleshoot-copilot/troubleshoot-firewall-settings?utm_source=chatgpt.com)

## **VS Code公式**

[image](https://www.google.com/s2/favicons?domain=https://code.visualstudio.com\&sz=32)

**Visual Studio Code Documentation**

1. [Debug chat interactions](https://code.visualstudio.com/docs/agents/agent-troubleshooting/chat-debug-view?utm_source=chatgpt.com)
2. [Debugging agent work](https://code.visualstudio.com/learn/foundations/debugging-and-whats-happening-behind-the-scenes?utm_source=chatgpt.com)
3. [Troubleshoot AI in VS Code](https://code.visualstudio.com/docs/agents/agent-troubleshooting/troubleshooting?utm_source=chatgpt.com)
4. [Debug and fix a bug with an agent](https://code.visualstudio.com/docs/agents/guides/fix-a-bug-with-agents?utm_source=chatgpt.com)
5. [Add debug session context to chat](https://code.visualstudio.com/docs/chat/copilot-chat-context?wt.mc_id=studentamb_682929\&utm_source=chatgpt.com)

# **13. 最終的な推奨方針**

今回の調査を踏まえ、GitHub Copilotのデバッグは次の5層で管理することを推奨します。

**Layer 1：Environment Diagnostics**

OS / IDE / Extensions / CLI / Authentication / Network

**Layer 2：Instruction & Context Diagnostics**

AGENTS.md / Instructions / Prompts / Skills / Context

**Layer 3：Agent Execution Diagnostics**

Agent / Subagent / Tools / MCP / Hooks / Execution Flow

**Layer 4：Application Diagnostics**

Source Code / Runtime / Call Graph / Data Flow / Tests

**Layer 5：Quality Assurance**

Traceability / Regression / Verification / Continuous Improvement

特に重要なのは、Layer 2とLayer 3です。

Copilotは通常のプログラムのように、すべての内部判断をソースコードのステップ実行で追跡できるわけではありません。

そのため、

- どの指示が読み込まれたか。
- どのコンテキストがモデルに渡されたか。
- どのToolが呼び出されたか。
- どのような結果が返されたか。
- どのファイルが変更されたか。

という実際に観測できる証拠を使ってデバッグすることが重要です。

また、Copilotのログだけでモデル内部の思考過程を完全に取得できるわけではありません。観測できるイベント、入出力、実行結果を根拠として原因を分析します。

## **私の推奨する次の取り組み**

これまで検討してきた `hondams/app-dev-standard` のAI開発標準や、Copilot・Claude・Geminiなどの共通指示資材管理と組み合わせるなら、次の成果物を独立した標準として整備する価値があります。

`github-copilot-debugging-guideline.md`

単なるトラブルシューティング集ではなく、次の内容を統合した実践標準にすることを推奨します。

1. Copilotの環境診断標準
2. Instructions / Contextの検証標準
3. Agent / Subagentの実行診断標準
4. MCP / Skills / Hooksの診断標準
5. デバッグログ・Traceability標準
6. アプリケーションデバッグ標準
7. テスト・回帰テスト標準
8. 問題管理・再発防止標準
9. 自動診断・品質評価標準

こうすることで、Copilotを単に使うだけでなく、**Copilotの動作を検証し、問題を再現し、原因を特定し、改善効果まで確認できる開発基盤**にできます。