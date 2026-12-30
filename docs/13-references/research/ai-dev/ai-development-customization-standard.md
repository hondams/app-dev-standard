# **生成AI共通カスタマイズ標準ガイドライン**

**対象：Claude Code / GitHub Copilot / Gemini CLI / OpenAI Codex など**

## **1. 結論・推奨方針**

複数の生成AI開発ツールを併用するのであれば、**各ツールの設定ファイルを個別に管理するのではなく、共通のAIカスタマイズ資材を一元管理し、各ツール向けの設定をアダプターとして配置する方式**を推奨します。

特に重要なのは、次の3つを分離することです。

1. **共通定義（Canonical Source）**：AIに与える共通ルール、Skills、Agents、Workflowsなどの本体。
2. **ツール固有定義（Tool Adapter）**：各AIツールが要求するファイル名、形式、配置場所への対応。
3. **セットアップ・同期機能（Installer / Synchronizer）**：共通定義を各ツールから利用できるようにする仕組み。

これにより、Claude Code用に作成した業務知識やSkillを、GitHub Copilot、Gemini CLI、Codexなどでも再利用できます。

**推奨アーキテクチャ**

**AI共通カスタマイズ資材**

共通ルール / Skills / Agents / Workflows / Templates

共通定義から各ツール向けに変換・同期

**Claude Code**

Tool Adapter

**GitHub Copilot**

Tool Adapter

**Gemini CLI**

Tool Adapter

**OpenAI Codex**

Tool Adapter

**各ツールから共通資材を利用**

同じ開発標準・業務知識・作業手順を再利用

私の推奨は、**共通資材を正本とし、各ツールのネイティブ形式を必要に応じて生成・同期するハイブリッド方式**です。

ただし、すべてを無理に共通形式に統一するのは適切ではありません。各ツール独自の高度な機能は、ツール固有の拡張として許容します。

## **2. 各AI開発ツールのカスタマイズ機能の比較**

まず、各ツールの公式ドキュメントを基準に、機能と配置場所を整理します。

### **2.1 機能・配置場所の比較**

| 機能               | Claude Code             | GitHub Copilot                     | Gemini CLI              | Codex                |
| ---------------- | ----------------------- | ---------------------------------- | ----------------------- | -------------------- |
| 共通指示             | `CLAUDE.md`             | `AGENTS.md` / Copilot Instructions | `GEMINI.md`             | `AGENTS.md`          |
| Skills           | `.claude/skills/`       | `.agents/skills/`                  | `.agents/skills/`       | `.agents/skills/`    |
| Agents           | `.claude/agents/`       | `.github/agents/`                  | `.gemini/agents/`       | 独自のAgent/Subagent機能  |
| Rules            | `.claude/rules/`        | `.github/instructions/`            | `GEMINI.md`等            | `AGENTS.md`          |
| Prompt Templates | Skills / Commands       | `.github/prompts/`                 | Commands                | Skills / Prompts     |
| Hooks            | `.claude/settings.json` | `.github/hooks/`                   | Hooks設定                 | Hooks設定              |
| MCP              | Claude設定                | MCP設定                              | MCP設定                   | MCP設定                |
| 設定ファイル           | `.claude/settings.json` | VS Code / Copilot設定                | `.gemini/settings.json` | `.codex/config.toml` |

注：これはプロジェクト単位の代表的な配置を示したものです。対応するIDE、CLI、実行環境、バージョンによって差があります。すべての機能が同じ範囲で利用できるわけではありません。

参考となる公式資料：

- [Claude Code – How Claude Code works](https://code.claude.com/docs/en/how-claude-code-works?_rsc=1tg4o\&utm_source=chatgpt.com)
- [GitHub Copilot – Customization cheat sheet](https://docs.github.com/en/copilot/reference/customization-cheat-sheet?utm_source=chatgpt.com)
- [Gemini CLI – GEMINI.md](https://github.com/google-gemini/gemini-cli/blob/main/docs/cli/gemini-md.md?utm_source=chatgpt.com)
- [Gemini CLI – Agent Skills](https://github.com/google-gemini/gemini-cli/blob/main/docs/cli/skills.md?utm_source=chatgpt.com)
- [Codex – Customization](https://learn.chatgpt.com/docs/customization/overview?translationFallback=ja-JP\&utm_source=chatgpt.com)

### **2.2 特に重要な共通規格：Agent Skills**

今回の設計で最も重要なのが、**Agent Skillsという共通規格**です。

Agent Skillsは、特定のAI製品に依存しない形で、AIエージェントに専門知識や作業手順を提供するためのオープンな仕様です。

基本構成は次のとおりです。

```
my-skill/
├── SKILL.md
├── scripts/
├── references/
└── assets/
```

| ファイル・フォルダ     | 用途                 |
| ------------- | ------------------ |
| `SKILL.md`    | Skillの定義、使用条件、作業手順 |
| `scripts/`    | 実行可能なスクリプト         |
| `references/` | 詳細な技術資料、規約、参考情報    |
| `assets/`     | テンプレート、画像、サンプルなど   |

`SKILL.md` はYAML FrontmatterとMarkdown本文で構成します。

```
---
name: code-review
description: Review source code for correctness, security, maintainability, and coding standards.
---

# Code Review Skill

## Purpose

Perform a structured code review.

## Procedure

1. Understand the change.
2. Identify potential defects.
3. Check security issues.
4. Check maintainability.
5. Report findings with evidence.
```

この方式のメリットは以下です。

- AIツール間でSkillの本体を共有できる。
- YAML FrontmatterによってSkillの識別・検索ができる。
- 必要なときだけ詳細な手順を読み込む。
- スクリプトやテンプレートを一緒に配布できる。
- Gitでバージョン管理できる。

公式仕様：[Agent Skills – Open Specification](https://github.com/agentskills/agentskills?utm_source=chatgpt.com)

また、GitHub Copilot、Gemini CLI、CodexもAgent Skillsとの連携を進めています。

[image](https://www.google.com/s2/favicons?domain=https://docs.github.com\&sz=32)

GitHub Docs+2



共通化を強く推奨

Skillsについては、各ツールの独自形式を最初から作るのではなく、Agent Skills仕様を共通の正本にするのが合理的です。

ただし、**Agent Skillsの共通仕様は、Agents、Hooks、MCP、Permissionsまで共通化する仕様ではありません。**

ここは明確に分離する必要があります。

## **3. カスタマイズ機能の分類と管理方針**

すべてのカスタマイズ機能を共通化するのではなく、共通化の可能性によって分類します。

### **3.1 共通化の優先順位**

| 機能                   | 共通化  | 推奨管理方法              |
| -------------------- | ---- | ------------------- |
| Project Instructions | 高    | AGENTS.mdを正本にする     |
| Skills               | 非常に高 | Agent Skills仕様      |
| Rules                | 高    | 共通Markdownから各ツールに展開 |
| Agents               | 中    | 共通定義＋ツール別Adapter    |
| Prompts              | 高    | 共通Markdown＋ツール別形式   |
| Workflows            | 高    | Skillsとして管理         |
| Hooks                | 低～中  | 共通要件＋ツール別実装         |
| MCP                  | 低～中  | 共通サーバー情報＋ツール別設定     |
| Permissions          | 低    | ツール別に安全設定           |
| Settings             | 低    | ツール別に管理             |
| Templates            | 非常に高 | 共通管理                |
| Scripts              | 非常に高 | Python等で共通化         |

### **3.2 InstructionsとRules**

InstructionsとRulesは、AIが常に守るべきルールを定義します。

例えば、

- 日本語で回答する。
- 既存アーキテクチャを尊重する。
- 変更前に影響範囲を調査する。
- テストを実行する。
- 不明な仕様を推測で確定しない。
- Gitの未コミット変更を勝手に破棄しない。

これらは特定のAIツールに依存しません。

そのため、共通のMarkdownファイルを正本にするのがよいでしょう。

ただし、ルールは適用範囲を分けます。

| 種類                      | 適用範囲       | 配置           |
| ----------------------- | ---------- | ------------ |
| Global Instructions     | すべてのプロジェクト | ユーザー環境       |
| Repository Instructions | リポジトリ全体    | リポジトリ直下      |
| Directory Instructions  | 特定ディレクトリ   | 対象ディレクトリ     |
| Language Rules          | 特定言語       | 共通Rules      |
| Framework Rules         | 特定フレームワーク  | 共通Rules      |
| Tool-specific Rules     | 特定AIツール    | Tool Adapter |

すべてをルートのInstructionsに記述すると、コンテキストが肥大化します。

そのため、常時読み込む指示は小さく保ち、詳細な規約は必要なときに参照させます。

Claude Codeでも、常時読み込む`CLAUDE.md`と、必要に応じて読み込むSkills・Rules・Subagentsなどを使い分けることが推奨されています。

[image](https://www.google.com/s2/favicons?domain=https://claude.com\&sz=32)

Claude by Anthropic+1



### **3.3 SkillsとAgentsの違い**

この2つは混同しやすいので、明確に区別します。

| 項目   | Skills        | Agents             |
| ---- | ------------- | ------------------ |
| 目的   | 作業能力・専門知識を提供  | 特定の役割を担当           |
| 主な内容 | 手順、規約、ノウハウ    | 役割、責任、制約           |
| 実行   | 必要なときに読み込む    | 独立した担当者として動く       |
| 再利用  | 複数Agentから利用可能 | Agentごとに役割を定義      |
| 例    | コードレビュー手順     | Code Reviewer      |
| 例    | SQL設計手順       | Database Architect |
| 例    | Git操作手順       | Release Manager    |

例えば、以下のように考えます。

**Agent：Code Reviewer**

役割：ソースコードの品質を検証する

**利用するSkills**

- code-review
- security-review
- coding-standard
- test-analysis

  **実行結果**
- 不具合候補
- セキュリティ問題
- 保守性の問題
- 改善提案

つまり、Agentは「誰が何を担当するか」、Skillは「どのように作業するか」です。

この分離によって、複数のAgentで同じSkillを再利用できます。

### **3.4 PromptsとWorkflows**

Promptは、AIに実行させる個別の指示です。

Workflowは、複数の作業を順序立てて実行する手順です。

例えば、

```
Requirements Analysis Workflow
    |
    +-- Analyze Requirements
    |
    +-- Identify Constraints
    |
    +-- Identify Dependencies
    |
    +-- Generate Requirements Document
    |
    +-- Validate Traceability
```

複数ステップからなる再利用可能な作業は、基本的にSkillとして管理します。

一方、単発の入力テンプレートや利用者が明示的に選択する指示はPromptとして管理します。

### **3.5 HooksとMCP**

この2つは共通化を急がない方がよい機能です。

**Hooks**

AIの動作に合わせて、決められた処理を自動実行する仕組みです。

例：

- ファイル編集後にFormatterを実行
- コマンド実行前に危険な操作を検査
- 作業終了時にテストを実行
- 特定ファイルへのアクセスを監査

Hooksは各ツールのイベントや設定形式が異なるため、共通の要件・処理ロジックを定義し、呼び出し部分を各ツール用に実装する方式を推奨します。

**MCP**

外部システムやデータソースにAIを接続するための仕組みです。

例：

- GitHub
- Jira
- PostgreSQL
- ファイルシステム
- 社内API
- ドキュメント管理システム

MCPサーバー自体は共有できますが、接続先、認証情報、権限、起動方法は各ツールの設定に依存します。

認証情報はリポジトリに保存せず、環境変数や各ツールの安全な設定領域で管理します。

## **4. 推奨フォルダ構成**

ここが今回の設計で最も重要な部分です。

私は、次の構成を推奨します。

### **4.1 全体構成**

```
repository-root/
│
├── AGENTS.md
├── CLAUDE.md
├── GEMINI.md
│
├── .agents/
│   └── skills/
│       ├── code-review/
│       │   ├── SKILL.md
│       │   ├── references/
│       │   └── scripts/
│       │
│       ├── requirements-analysis/
│       │   ├── SKILL.md
│       │   └── references/
│       │
│       ├── architecture-design/
│       │   └── SKILL.md
│       │
│       ├── test-design/
│       │   └── SKILL.md
│       │
│       └── git-workflow/
│           └── SKILL.md
│
├── .ai/
│   │
│   ├── README.md
│   │
│   ├── instructions/
│   │   ├── common.md
│   │   ├── coding.md
│   │   ├── security.md
│   │   ├── testing.md
│   │   └── documentation.md
│   │
│   ├── rules/
│   │   ├── common/
│   │   ├── languages/
│   │   │   ├── python.md
│   │   │   ├── java.md
│   │   │   ├── csharp.md
│   │   │   ├── typescript.md
│   │   │   └── sql.md
│   │   └── frameworks/
│   │
│   ├── agents/
│   │   ├── definitions/
│   │   │   ├── architect.md
│   │   │   ├── developer.md
│   │   │   ├── code-reviewer.md
│   │   │   └── tester.md
│   │   │
│   │   └── adapters/
│   │       ├── claude/
│   │       ├── copilot/
│   │       ├── gemini/
│   │       └── codex/
│   │
│   ├── prompts/
│   │   ├── requirements/
│   │   ├── architecture/
│   │   ├── development/
│   │   ├── review/
│   │   └── testing/
│   │
│   ├── workflows/
│   │   ├── requirements-analysis.md
│   │   ├── architecture-design.md
│   │   ├── implementation.md
│   │   └── release.md
│   │
│   ├── hooks/
│   │   ├── common/
│   │   └── adapters/
│   │       ├── claude/
│   │       ├── copilot/
│   │       ├── gemini/
│   │       └── codex/
│   │
│   ├── mcp/
│   │   ├── servers.md
│   │   └── adapters/
│   │
│   ├── templates/
│   │   ├── agent/
│   │   ├── skill/
│   │   ├── prompt/
│   │   └── workflow/
│   │
│   ├── schemas/
│   │   ├── skill/
│   │   └── agent/
│   │
│   └── config/
│       ├── ai-tools.yaml
│       └── setup.yaml
│
├── .claude/
│   ├── agents/
│   ├── rules/
│   └── settings.json
│
├── .github/
│   ├── copilot-instructions.md
│   ├── instructions/
│   ├── agents/
│   └── prompts/
│
├── .gemini/
│   ├── agents/
│   └── settings.json
│
├── .codex/
│   └── config.toml
│
└── scripts/
    └── ai/
        ├── setup-ai.py
        ├── validate-ai.py
        └── README.md
```

この構成では、次のように役割を分けています。

| フォルダ                      | 役割                 | 正本      |
| ------------------------- | ------------------ | ------- |
| `.agents/skills/`         | 共通Skills           | Yes     |
| `.ai/instructions/`       | 共通Instructions     | Yes     |
| `.ai/rules/`              | 共通Rules            | Yes     |
| `.ai/agents/definitions/` | 共通Agent定義          | Yes     |
| `.ai/agents/adapters/`    | Agentのツール別変換定義     | Yes     |
| `.ai/prompts/`            | 共通Prompt           | Yes     |
| `.ai/workflows/`          | 共通Workflow         | Yes     |
| `.ai/hooks/`              | Hook共通ロジック・Adapter | Yes     |
| `.ai/mcp/`                | MCPの共通定義           | Yes     |
| `.claude/`                | Claude Code用       | Adapter |
| `.github/`                | GitHub Copilot用    | Adapter |
| `.gemini/`                | Gemini CLI用        | Adapter |
| `.codex/`                 | Codex用             | Adapter |
| `scripts/ai/`             | セットアップ・検証          | 実行プログラム |

### **4.2 なぜ&#x20;**`.ai/`**&#x20;と&#x20;**`.agents/`**&#x20;を分けるのか？**

この設計には理由があります。

`.agents/` はAgent Skillsの共通配置場所として利用します。

一方、`.ai/` はAgent Skillsだけに限定されない、AI開発環境全体の管理場所です。

例えば、次のものはAgent Skillsの仕様には含まれません。

- 共通Instructions
- Agentの役割定義
- Prompt Templates
- Workflow定義
- Hooks
- MCP設定
- AIツールの構成管理

これらをすべて`.agents/`に格納するのは、責任範囲が曖昧になります。

したがって、以下の責任分担が適切です。

```
.ai/
  AIカスタマイズ資材全体の管理

.agents/
  Agent Skills標準に従う共通Skillの管理

.claude/
  Claude Code固有の設定

.github/
  GitHub Copilot固有の設定

.gemini/
  Gemini CLI固有の設定

.codex/
  Codex固有の設定
```

### **4.3 Skillsの配置について**

特に注目すべき点は、`.agents/skills/`です。

Codex、GitHub Copilot、Gemini CLIでは、この場所を共通Skillsの配置先として利用できます。

Claude Codeでは、`.claude/skills/`を標準の配置先として使用するため、セットアップ時に`.agents/skills/`から同期する方式にします。

GitHub Copilotは`.agents/skills/`を含む複数の配置場所をサポートしています。

[image](https://www.google.com/s2/favicons?domain=https://docs.github.com\&sz=32)

GitHub Docs+2



**Skillsの配置・同期**

`.agents/skills/`

Canonical Source

共通Skillsの正本

セットアップスクリプトで同期

`.claude/skills/`

Claude Code用コピー

Copilot、Gemini CLI、Codexは共通配置を直接参照する構成を基本とします。

## **5. 各AIツール用の入口ファイル**

共通Instructionsを正本にしても、各ツールが読み込む入口ファイルは用意しておくことを推奨します。

### **5.1 AGENTS.md**

共通の最重要ファイル

配置：

```
AGENTS.md
```

Codex、GitHub Copilot、Claude Codeなどで活用できる共通の指示ファイルです。

内容例：

```
# AI Agent Instructions

## 1. Purpose

This repository provides shared AI development standards.

All AI coding agents must follow the applicable instructions
defined in this repository.

## 2. Instruction Hierarchy

1. System and platform-level instructions
2. Repository-level AGENTS.md
3. Directory-level AGENTS.md
4. Applicable shared rules
5. Applicable Skills
6. Task-specific user instructions

Resolve conflicts according to instruction authority
and applicable tool-specific precedence.

## 3. Language

- Use Japanese for user-facing communication.
- Use English for source code identifiers unless otherwise specified.
- Keep technical terms in their commonly accepted form.

## 4. Development Principles

- Understand the existing architecture before making changes.
- Follow existing coding conventions.
- Avoid unnecessary modifications.
- Preserve backward compatibility unless explicitly instructed otherwise.
- Do not invent requirements or technical constraints.

## 5. Change Management

Before making changes:

1. Understand the requested changes.
2. Identify affected files and components.
3. Check dependencies and impacts.
4. Explain important design decisions.

## 6. Verification

After changes:

1. Run applicable tests.
2. Check formatting and static analysis.
3. Review the final diff.
4. Report verification results.

Never claim that a test passed unless it was actually executed.

## 7. Git Safety

- Never discard existing user changes.
- Never execute destructive Git operations without authorization.
- Do not commit or push unless explicitly requested.

## 8. Shared Customizations

- Use `.agents/skills/` for shared Agent Skills.
- Use `.ai/` for shared AI customization resources.
- Follow tool-specific adapters where necessary.
- Do not duplicate shared definitions unnecessarily.
```

### **5.2 CLAUDE.md**

配置：

```
CLAUDE.md
```

Claude Code用の入口ファイルです。

```
# Claude Code Instructions

@AGENTS.md

## Claude Code Specific Instructions

- Follow Claude Code project settings.
- Use `.claude/agents/` for Claude-specific subagents.
- Use `.claude/rules/` for Claude-specific rules.
- Use `.claude/skills/` for synchronized shared Skills.
- Keep Claude-specific configurations in `.claude/`.

Shared definitions must remain in their canonical locations.
Do not independently modify generated adapter files.
```

Claude Codeは`CLAUDE.md`から別ファイルを参照できます。また、`AGENTS.md`をプロジェクト指示として利用することもできます。

[image](https://www.google.com/s2/favicons?domain=https://code.claude.com\&sz=32)

Claude Code Docs+1



### **5.3 GEMINI.md**

配置：

```
GEMINI.md
```

```
# Gemini CLI Instructions

@./AGENTS.md

## Gemini CLI Specific Instructions

- Use `.gemini/agents/` for Gemini-specific agents.
- Use `.agents/skills/` for shared Agent Skills.
- Keep Gemini-specific settings in `.gemini/`.
- Follow the shared development standards.
```

Gemini CLIは`GEMINI.md`から`@`形式で別ファイルをインポートできます。

また、`settings.json`の`context.fileName`でコンテキストファイル名を変更する方法もあります。

[image](https://www.google.com/s2/favicons?domain=https://github.com\&sz=32)

GitHub



### **5.4 GitHub Copilot**

配置：

```
.github/copilot-instructions.md
```

```
# GitHub Copilot Instructions

Follow the repository-level instructions defined in:

- `/AGENTS.md`

## Shared Resources

- Shared Skills: `.agents/skills/`
- Shared Rules: `.ai/rules/`
- Shared Agent Definitions: `.ai/agents/definitions/`
- Shared Prompts: `.ai/prompts/`

## Copilot Specific Resources

- Custom Agents: `.github/agents/`
- Prompt Files: `.github/prompts/`
- Path-specific Instructions: `.github/instructions/`

Keep Copilot-specific configuration in `.github/`.
```

Copilotでは、共通Instructions、Prompt Files、Custom Agents、Agent Skillsを分けて管理できます。

[image](https://www.google.com/s2/favicons?domain=https://docs.github.com\&sz=32)

GitHub Docs+1



### **5.5 Codex**

配置：

```
.codex/config.toml
```

Codexはルートの`AGENTS.md`を利用できます。

また、ユーザー環境とプロジェクト環境の設定を分離できます。

```
~/.codex/AGENTS.md
~/.codex/config.toml

repository/
├── AGENTS.md
└── .codex/
    └── config.toml
```

Codexでは、プロジェクトの基本指示、Skills、MCP、Subagents、設定ファイルをそれぞれの責任に応じて分離します。

[image](https://www.google.com/s2/favicons?domain=https://learn.chatgpt.com\&sz=32)

ChatGPT Learn+1



## **6. Agentsの共通管理方式**

AgentsはSkillsと違い、各ツールの定義形式や機能が完全には統一されていません。

したがって、共通のAgent定義を作り、各ツール用に変換する方式を推奨します。

### **6.1 共通Agent定義**

配置：

```
.ai/agents/definitions/code-reviewer.md
```

内容例：

```
---
id: code-reviewer
name: Code Reviewer
description: Reviews source code for defects, security, and maintainability.
version: 1.0.0
---

# Role

You are a specialized Code Reviewer.

# Responsibilities

- Detect defects.
- Identify security vulnerabilities.
- Evaluate maintainability.
- Check coding standards.
- Identify missing tests.

# Constraints

- Do not modify source files.
- Do not make assumptions without evidence.
- Report findings with file paths and line references.

# Required Skills

- code-review
- security-review
- test-analysis

# Output

1. Summary
2. Critical Findings
3. Major Findings
4. Minor Findings
5. Recommendations
```

この定義を正本にします。

### **6.2 ツール別Adapter**

例えば、Claude Codeでは次のような形式でAgentを定義します。

```
.claude/agents/code-reviewer.md
```

Gemini CLIでは、

```
.gemini/agents/code-reviewer.md
```

GitHub Copilotでは、

```
.github/agents/code-reviewer.agent.md
```

などのネイティブ形式に合わせます。

Gemini CLIはYAML Frontmatter付きMarkdownのAgent定義をサポートしています。

[image](https://www.google.com/s2/favicons?domain=https://github.com\&sz=32)

GitHub



Codexについては、共通Agent定義をそのままCodexのネイティブAgent定義として扱うのではなく、Codexが提供するSubagent・委譲機能に合わせて設計します。

**重要：Agent定義を単純コピーしても、各ツールで同じ動作になるとは限りません。**

例えば、

- 使用可能なツール
- 権限
- モデル指定
- 並列実行
- Agent間の委譲
- 終了条件
- 結果の受け渡し

などは各ツールの機能に依存します。

そのため、共通定義では役割・責任・制約・成果物を管理し、実行方式はAdapterで管理するのが適切です。

## **7. セットアップスクリプトは必要か？**

導入を推奨

結論として、複数のAIツールを利用するのであれば、セットアップスクリプトを作る価値があります。

ただし、最初から大規模なインストーラーを開発する必要はありません。

最初は、以下の3つの機能で十分です。

1. Skillsの同期
2. 共通資材の検証
3. 各ツール用ファイルの存在確認

### **7.1 スクリプトの役割**

| スクリプト                  | 目的               | 優先度              |
| ---------------------- | ---------------- | ---------------- |
| `setup-ai.py`          | AIツール向け資材のセットアップ | 必須               |
| `validate-ai.py`       | 共通資材の検証          | 必須               |
| `generate-adapters.py` | ツール固有ファイルの生成     | 将来               |
| `sync-skills.py`       | Skills同期         | setup-ai.pyに統合可能 |
| `check-ai-tools.py`    | インストール済みツールの確認   | 将来               |

### **7.2 セットアップの実行イメージ**

Windows：

```
python scripts/ai/setup-ai.py --install
```

macOS / Linux：

```
python3 scripts/ai/setup-ai.py --install
```

検証：

```
python scripts/ai/validate-ai.py
```

想定する処理：

```
Start
  |
  +-- Check Python version
  |
  +-- Check repository structure
  |
  +-- Validate shared Skills
  |
  +-- Validate AGENTS.md
  |
  +-- Synchronize Skills
  |      |
  |      +-- .agents/skills/
  |      |
  |      +-- .claude/skills/
  |
  +-- Check tool adapter files
  |
  +-- Report results
  |
  End
```

### **7.3 同期方法の比較**

| 方法                 | Windows | macOS/Linux | 推奨 |
| ------------------ | ------- | ----------- | -- |
| コピー                | ○       | ○           | ◎  |
| Symbolic Link      | ○       | ○           | △  |
| Directory Junction | ○       | ×           | △  |
| Git Submodule      | ○       | ○           | △  |
| 外部Package          | ○       | ○           | 将来 |

**最初はコピー方式を推奨します。**

理由：

- 管理者権限や特殊な設定を必要としにくい。
- Windowsでも安定して利用できる。
- GitHub上のリポジトリをそのまま利用できる。
- 各ツールの標準配置に合わせられる。
- トラブル発生時に原因を特定しやすい。

Symlinkは容量を節約できますが、Windowsの権限・Git設定・ツール側のリンク解決などを考慮する必要があります。

## **8. 実装するセットアップスクリプト**

ここでは、最初の導入に必要な実装を提示します。

Python標準ライブラリだけを使用します。

外部パッケージは不要です。

### **8.1 ファイル構成**

```
repository-root/
│
├── .agents/
│   └── skills/
│
├── .claude/
│   └── skills/
│
└── scripts/
    └── ai/
        ├── setup-ai.py
        ├── validate-ai.py
        └── README.md
```

### **8.2 setup-ai.py**

配置：

```
scripts/ai/setup-ai.py
```

このスクリプトは、共通SkillsをClaude Code用のディレクトリにコピーします。

また、コピー前にSkillの基本構造を検証します。

```
#!/usr/bin/env python3"""Setup shared AI customizations.Canonical Skills:    .agents/skills/Claude Code target:    .claude/skills/No third-party dependencies."""from __future__ import annotationsimport argparseimport reimport shutilimport sysfrom pathlib import PathROOT = Path(__file__).resolve().parents[2]SOURCE = ROOT / ".agents" / "skills"TARGET = ROOT / ".claude" / "skills"REQUIRED_FIELDS = ("name", "description")def validate_skill(skill_dir: Path) -> list[str]:    errors = []    skill_file = skill_dir / "SKILL.md"
```

**この実装の注意点**

- コピー先に既存ファイルがある場合、同じ名前のファイルは上書きされます。
- コピー先だけに存在するファイルは削除しません。
- 古いSkillの削除は自動実行しません。
- `.claude/skills/`に独自編集を行わず、正本の`.agents/skills/`を編集してください。
- 初回導入時は、既存の`.claude/skills/`を確認してください。

### **8.3 validate-ai.py**

配置：

```
scripts/ai/validate-ai.py
```

共通資材の存在と基本的な構造を検証します。

```
#!/usr/bin/env python3from pathlib import Pathimport sysROOT = Path(__file__).resolve().parents[2]REQUIRED_FILES = [    "AGENTS.md",    "CLAUDE.md",    "GEMINI.md",    ".github/copilot-instructions.md",]REQUIRED_DIRS = [    ".agents/skills",    ".ai/instructions",    ".ai/rules",    ".ai/agents/definitions",    ".ai/prompts",    ".ai/workflows",    ".claude",    ".github/agents",    ".gemini",    ".codex",    "scripts/ai",]def main() -> int:    errors = []    print(f"[INFO] Repository: {ROOT}")
```

これは初期版です。今後は、SkillのFrontmatter検証、AgentのSchema検証、Adapterの整合性検証などを追加できます。

### **8.4 scripts/ai/README.md**

配置：

```
scripts/ai/README.md
```

```
# AI Customization Setup

## Requirements

- Python 3.10 or later
- No third-party dependencies

## Install

Windows:

    python scripts/ai/setup-ai.py --install

macOS / Linux:

    python3 scripts/ai/setup-ai.py --install

## Validate

    python scripts/ai/validate-ai.py

## Architecture

Canonical shared Skills:

    .agents/skills/

Claude Code synchronized Skills:

    .claude/skills/

The canonical source must always be edited directly.

Generated or synchronized files must not be
independently maintained.
```

## **9. Global設定とRepository設定の分離**

ここまでの構成はRepository単位です。

しかし、複数のプロジェクトで共通のAIカスタマイズを使う場合、ユーザー環境にも共通資材を配置する方が便利です。

### **9.1 推奨する2階層構成**

**Global（ユーザー環境）**

すべての開発プロジェクトで再利用

```
User Home/
├── .agents/skills/
├── .claude/
│   ├── CLAUDE.md
│   └── skills/
├── .gemini/
│   └── GEMINI.md
└── .codex/
    └── AGENTS.md
```

**Repository（プロジェクト環境）**

そのプロジェクト固有のルール・Skills・Agents

```
repository/
├── AGENTS.md
├── CLAUDE.md
├── GEMINI.md
├── .agents/skills/
├── .ai/
├── .claude/
├── .github/
├── .gemini/
└── .codex/
```

### **9.2 GlobalとRepositoryの使い分け**

| 管理対象          | Global | Repository  |
| ------------- | ------ | ----------- |
| 回答言語・回答形式     | ○      | 必要に応じて上書き   |
| 一般的な開発ルール     | ○      | プロジェクト固有の追加 |
| セキュリティ標準      | ○      | プロジェクト固有の追加 |
| 言語別Skills     | ○      | 必要なものだけ     |
| フレームワークSkills | ○      | 必要なものだけ     |
| プロジェクトアーキテクチャ | ×      | ○           |
| プロジェクト固有Agent | ×      | ○           |
| プロジェクト固有MCP   | △      | ○           |
| プロジェクト固有Hooks | △      | ○           |

GlobalとRepositoryの指示が競合する場合は、各ツールの読み込み・優先順位に従って解決します。共通の設計上も、同じルールを重複定義しないことが重要です。

なお、Globalの配置先はツールごとに異なります。例えば、Codexは`~/.agents/skills/`、Claude Codeは`~/.claude/skills/`、Gemini CLIは`~/.gemini/skills/`などを利用します。

[image](https://www.google.com/s2/favicons?domain=https://learn.chatgpt.com\&sz=32)

ChatGPT Learn+2



## **10. GitHubによる共通資材の配布**

将来的には、共通AIカスタマイズ資材を独立したGitHubリポジトリにすることを推奨します。

例えば、次のような構成です。

```
github.com/organization/
│
├── ai-development-standard/
│
├── ai-skills/
│
├── ai-agents/
│
└── ai-tool-adapters/
```

ただし、最初から4つのリポジトリに分割する必要はありません。

### **10.1 推奨する初期構成**

まずは1つのリポジトリで管理します。

```
ai-development-standard/
│
├── AGENTS.md
├── CLAUDE.md
├── GEMINI.md
│
├── .agents/
│   └── skills/
│
├── .ai/
│   ├── instructions/
│   ├── rules/
│   ├── agents/
│   ├── prompts/
│   ├── workflows/
│   ├── hooks/
│   ├── mcp/
│   ├── templates/
│   └── schemas/
│
├── .claude/
├── .github/
├── .gemini/
├── .codex/
│
├── scripts/
│   └── ai/
│
└── docs/
    ├── architecture/
    ├── standards/
    └── guides/
```

### **10.2 各プロジェクトでの利用方法**

例えば、別の開発リポジトリから共通資材を導入します。

```
project-a/
project-b/
project-c/
```

各リポジトリで、共通標準を取得してセットアップします。

```
git clone https://github.com/organization/ai-development-standard.git
```

あるいは、共通標準をGit Submoduleとして参照する方法もあります。

| 方法               | メリット        | デメリット      |
| ---------------- | ----------- | ---------- |
| コピー              | 簡単・独立性が高い   | 更新の反映が必要   |
| Git Submodule    | バージョン固定     | 操作が複雑      |
| Git Subtree      | 通常のGit管理に近い | 更新管理が必要    |
| Package配布        | バージョン管理が容易  | 初期構築が必要    |
| セットアップスクリプトによる取得 | 柔軟性が高い      | 取得・更新処理が必要 |

私の推奨は、最初はGitHub上の共通リポジトリを正本として、セットアップスクリプトで必要な資材をコピーする方式です。

将来的には、バージョン固定・更新管理を追加します。

## **11. 運用上の重要な設計ルール**

### **11.1 正本と生成物を明確にする**

最も避けたいのは、同じ定義が複数の場所に存在して、それぞれ別々に更新されることです。

例えば、

```
.ai/agents/definitions/code-reviewer.md
.claude/agents/code-reviewer.md
.github/agents/code-reviewer.agent.md
.gemini/agents/code-reviewer.md
```

これらをそれぞれ独立して管理すると、内容が不一致になります。

したがって、

- 共通定義を編集する。
- Adapterを生成する。
- 生成物の変更を検証する。
- 各ツールで動作確認する。

という運用にします。

### **11.2 セキュリティ**

以下は必ず守るべきです。

| 対象           | 方針             |
| ------------ | -------------- |
| API Key      | Gitにコミットしない    |
| Access Token | 環境変数・Secret管理  |
| MCP認証情報      | 各ツールの安全な設定領域   |
| Permissions  | 最小権限           |
| Hooks        | 実行内容を明示        |
| Scripts      | 実行前に内容を確認      |
| 外部Skills     | 信頼できる提供元を使用    |
| 外部Agents     | 使用可能なツール・権限を確認 |

特にSkillsはMarkdownだけでなく、実行スクリプトも含められます。

したがって、外部から取得したSkillを無条件に実行しないことが重要です。

### **11.3 CIによる検証**

GitHub Actionsなどを利用して、共通資材の品質を自動検証することも推奨します。

検証項目：

1. SkillsのFrontmatter検証
2. Skillディレクトリ名とnameの一致
3. 必須ファイルの存在確認
4. Agent定義のSchema検証
5. Adapterと共通定義の整合性確認
6. 不正な参照パスの検出
7. 秘密情報の混入検査
8. スクリプトの構文検査

これにより、AIカスタマイズ資材自体をソフトウェアと同様に品質管理できます。

## **12. 他の方式との比較・最終評価**

今回の目的を達成するための構成方式を比較します。

| 評価項目         | 各ツール個別管理 | 共通Markdownのみ | 共通資材＋Adapter |
| ------------ | -------- | ------------ | ------------ |
| 共通化          | 低        | 高            | 高            |
| ツール固有機能      | 高        | 低            | 高            |
| 保守性          | 低        | 中            | 高            |
| 拡張性          | 低        | 中            | 高            |
| 導入容易性        | 高        | 高            | 中            |
| バージョン管理      | 中        | 高            | 高            |
| 自動セットアップ     | 低        | 低            | 高            |
| 多数のAIツールへの対応 | 低        | 中            | 高            |



最終推奨

**共通資材＋Tool Adapter方式**



理由は、共通化と各ツール固有機能の両方を維持できるためです。

特に、新しいAI開発ツールが追加された場合でも、既存のSkillsやInstructionsを全面的に作り直す必要がありません。

## **13. 推奨する導入ロードマップ**

最初からすべてを実装するより、段階的に導入する方がよいでしょう。

1. **Phase 1：共通資材の標準化**
   - `AGENTS.md`を作成
   - `.ai/`を作成
   - `.agents/skills/`を作成
   - Agent Skills形式を採用
   - Claude Code / Gemini CLI / Copilot / Codexの入口を用意
2. **Phase 2：セットアップ・検証**
   - `setup-ai.py`
   - `validate-ai.py`
   - Claude Skillsの同期
   - 資材の整合性検証
3. **Phase 3：Agents・Promptsの共通化**
   - Agent共通定義
   - ツール別Adapter
   - Prompt Templates
   - Workflow定義
4. **Phase 4：高度な機能**
   - Hooks
   - MCP
   - Permissions
   - Agent間の委譲
   - 並列実行
5. **Phase 5：標準の配布・自動化**
   - GitHub共通リポジトリ
   - バージョン管理
   - 更新スクリプト
   - CI検証
   - 各AIツールでの互換性テスト

## **14. 追加で参照すべき公式資料・プロジェクト**

今後の実装では、以下を継続的に確認するとよいでしょう。

| 対象              | 公式・参考資料                                                                                                                                      |
| --------------- | -------------------------------------------------------------------------------------------------------------------------------------------- |
| Agent Skills仕様  | [Agent Skills Specification](https://github.com/agentskills/agentskills?utm_source=chatgpt.com)                                              |
| Claude Code     | [Claude Code Documentation](https://code.claude.com/docs/en/how-claude-code-works?_rsc=1tg4o\&utm_source=chatgpt.com)                        |
| Claude Skills   | [Extend Claude with Skills](https://t.co/WJSHbCSHTd?utm_source=chatgpt.com)                                                                  |
| Claude Settings | [Claude Settings](https://code.claude.com/docs/en/settings?_rsc=vr6dg\&utm_source=chatgpt.com)                                               |
| GitHub Copilot  | [Customization Cheat Sheet](https://docs.github.com/en/copilot/reference/customization-cheat-sheet?utm_source=chatgpt.com)                   |
| Gemini CLI      | [GEMINI.md](https://github.com/google-gemini/gemini-cli/blob/main/docs/cli/gemini-md.md?utm_source=chatgpt.com)                              |
| Gemini Agents   | [Subagents](https://github.com/google-gemini/gemini-cli/blob/main/docs/core/subagents.md?utm_source=chatgpt.com)                             |
| Gemini Skills   | [Agent Skills](https://github.com/google-gemini/gemini-cli/blob/main/docs/cli/skills.md?utm_source=chatgpt.com)                              |
| OpenAI Codex    | [Codex Customization](https://learn.chatgpt.com/docs/customization/overview?translationFallback=ja-JP\&utm_source=chatgpt.com)               |
| Codex Agent設計   | [OpenAI Agent Customization Guidance](https://github.com/openai/skills/blob/main/skills/.system/openai-docs/SKILL.md?utm_source=chatgpt.com) |
| 複数ツール対応の実例      | [AI Standards](https://github.com/guillempuche/ai-standards?utm_source=chatgpt.com)                                                          |

なお、公式仕様は更新されるため、実際の導入時には各ツールのバージョンと対応状況を再確認してください。

# **15. 最終的な推奨仕様**

今回の目的に対して、私なら以下を標準として採用します。

# **AI Development Customization Standard**

推奨アーキテクチャ

**基本原則**

1. `AGENTS.md`を共通Instructionsの入口とする。
2. `.agents/skills/`を共通Skillsの正本とする。
3. `.ai/`にAIカスタマイズ資材全体を管理する。
4. Agentsは共通定義とTool Adapterに分ける。
5. 各ツール固有設定は各ツールの標準配置を利用する。
6. セットアップスクリプトで資材を同期する。
7. 共通資材と生成物を区別する。
8. GitHubでバージョン管理する。
9. CIで構造・整合性を検証する。
10. 新しいAIツールを追加しやすい設計にする。

**初期導入するもの**

- `AGENTS.md`
- `CLAUDE.md`
- `GEMINI.md`
- `.github/copilot-instructions.md`
- `.agents/skills/`
- `.ai/`
- `.claude/`
- `.github/`
- `.gemini/`
- `.codex/`
- `scripts/ai/setup-ai.py`
- `scripts/ai/validate-ai.py`

## **16. さらに検討したい重要事項**

最後に、今回の設計を将来のAI Development Orchestratorにも利用するのであれば、もう一段階上の設計を検討する価値があります。

**AIカスタマイズ資材を単なるMarkdownファイルの集合ではなく、管理可能な標準仕様として扱うこと**です。

例えば、以下のようなメタデータを持たせます。

| 項目            | 例                                 |
| ------------- | --------------------------------- |
| ID            | `SKILL-CODE-REVIEW`               |
| Name          | Code Review                       |
| Type          | SKILL                             |
| Version       | 1.0.0                             |
| Scope         | GLOBAL / REPOSITORY               |
| Compatibility | Claude / Copilot / Gemini / Codex |
| Dependencies  | security-review                   |
| Status        | ACTIVE                            |
| Owner         | Development Standards             |
| Validation    | REQUIRED                          |

この管理方式なら、将来的に次のことも可能になります。

- AIカスタマイズ資材の依存関係管理
- 各AIツールの対応状況管理
- バージョンアップ時の影響分析
- Skills・Agentsの自動生成
- AIツールへの一括セットアップ
- 共通資材の品質管理
- 利用実績に基づく改善

これは、将来構築するAI Development Orchestratorの資材管理にも応用できます。

**私の最終的な判断は、まずAgent Skillsを共通規格として採用し、AGENTS.mdを共通指示の基盤とし、**`.ai/`**を全体管理領域とする構成です。**

AgentsやHooksなどは無理に共通規格に押し込まず、共通定義とAdapterを分離することで、長期的な保守性と拡張性を確保できます。