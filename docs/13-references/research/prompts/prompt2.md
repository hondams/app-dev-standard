# `2.application-development-process-catalog.md` 更新指示書

## 1. 目的

既存のアプリケーション開発標準体系を維持・発展させるため、既存の文書0〜6および追加の参考資料を入力として、次の文書を体系的・網羅的に更新してください。

**更新対象**

`2.application-development-process-catalog.md`

**文書名**

Application Development Process Catalog — 工程・活動・タスクカタログ

本書を、アプリケーション開発ライフサイクル全体におけるProcess / Activity / Taskの正式な定義・管理マスタとして整備することが目的です。

単に工程や活動を列挙するのではなく、開発プロセスの全体像、階層構造、責務、実施内容、入出力、成果物、完了条件、依存関係、管理属性を一貫した体系として定義してください。

---

## 2. 入力資料

以下の資料を必ず確認してください。

### 既存の標準文書

- 文書0：アプリケーション構築に必要な工程の網羅的整理と推奨プロセス
  - https://raw.githubusercontent.com/hondams/app-dev-standard/refs/heads/main/docs/references/0.app-dev-phases.md
- 文書1：Application Development Lifecycle Standard — 全工程の標準定義
  - https://raw.githubusercontent.com/hondams/app-dev-standard/refs/heads/main/docs/references/1.application-development-lifecycle-standard.md
- 文書2：Application Development Process Catalog — 工程・活動・タスク（今回の更新対象）
  - https://github.com/hondams/app-dev-standard/raw/refs/heads/main/docs/references/2.application-development-process-catalog.md
- 文書3：Development Artifact Catalog — 成果物カタログ
  - https://raw.githubusercontent.com/hondams/app-dev-standard/refs/heads/main/docs/references/3.development-artifact-catalog.md
- 文書4：Development Governance Standard — 開発ガバナンス標準
  - https://raw.githubusercontent.com/hondams/app-dev-standard/refs/heads/main/docs/references/4.development-governance-standard.md
- 文書5：Phase Gate and Definition of Done Standard — 工程完了基準
  - https://raw.githubusercontent.com/hondams/app-dev-standard/refs/heads/main/docs/references/5.phase-gate-and-definition-of-done-standard.md
- 文書6：Engineering Standards — 技術標準
  - https://raw.githubusercontent.com/hondams/app-dev-standard/refs/heads/main/docs/references/6.engineering-standards.md

### 追加参考資料

- Process / Activity / Taskの体系案、分析資料、定義案を確認してください。
  - https://raw.githubusercontent.com/hondams/app-dev-standard/refs/heads/main/docs/references/2.1.application-development-process-master.md

これらは更新のための入力・参考資料です。既存標準との整合性を確認せず、そのまま転記してはいけません。

### 資料の確認ルール

1. 提示されたURLを実際に開き、各文書の内容を確認する。
2. 文書間の参照関係、定義、用語、ID体系、責務、適用範囲を確認する。
3. 既存文書の定義と追加参考資料の内容を比較する。
4. 重複、矛盾、欠落、曖昧さ、責務の重なりを抽出する。
5. 不明な内容を推測で確定しない。
6. 取得できないURLや内容が不完全な資料は明示する。
7. 既存文書0〜6を、相互に独立した資料ではなく、一つの標準体系として扱う。

---

## 3. 基本方針

### 3.1 既存標準との整合性を最優先する

今回の作業は、文書2の更新です。

新しい開発方法論を独自に作ることが目的ではありません。

既存文書0〜6で定義されている標準体系を尊重し、文書間の整合性を維持しながら、Process / Activity / Taskの定義を完成させてください。

### 3.2 既存定義を安易に変更しない

次の方針を守ってください。

- 既存の工程ID・名称・定義は原則維持する。
- 既存のProcess / Activity / Task IDが存在する場合は、原則として維持する。
- 既存の成果物IDや参照関係を無断で変更しない。
- 不足している定義は追加する。
- 重複している定義は整理・統合する。
- 責務が曖昧な定義は明確化する。
- 変更が必要な場合は、変更理由と影響範囲を示す。
- 既存の標準文書間に矛盾がある場合は、勝手に解消せず、矛盾と推奨対応を明示する。

### 3.3 網羅性と実用性を両立する

以下を満たすことを目指してください。

- エンタープライズレベルのアプリケーション開発に適用できる。
- ウォーターフォール、アジャイル、ハイブリッドに適用できる。
- 小規模開発から大規模開発まで適用できる。
- 新規開発、機能追加、改修、再構築、移行、廃止に対応できる。
- クラウド、オンプレミス、ハイブリッド環境に対応できる。
- セキュリティ、品質、運用、保守、ガバナンスを含む。
- DevOps、CI/CD、IaC、Observability、SREなどを含む。
- AI駆動開発、生成AI、AIエージェントを利用する開発にも対応できる。

ただし、すべてのプロジェクトにすべてのタスクを一律適用するのではなく、適用条件やテーラリング方針も定義してください。

---

## 4. プロセス体系の基本構造

Process / Activity / Taskの階層を明確にしてください。

| 階層 | 定義 | 役割 |
|---|---|---|
| Lifecycle | 開発ライフサイクル | 開発全体の最上位構造 |
| Phase | 工程 | ライフサイクルを構成する工程 |
| Process | プロセス | 工程内の目的を達成する一連の活動 |
| Activity | 活動 | プロセスを構成する具体的な活動 |
| Task | タスク | 実行可能な最小単位の作業 |

各階層の定義、責務、粒度、包含関係、識別ルールを明確にしてください。

Taskは、担当者が実行内容と完了状態を判断できる具体性を持たせてください。

---

## 5. 全15工程の整合性確認

既存文書1の工程定義を正とし、次の15工程体系との整合性を確認してください。

1. 企画・構想（Concept）
2. 事業・実現可能性評価（Feasibility）
3. プロジェクト立ち上げ（Initiation）
4. 計画（Planning）
5. 要求分析・要件定義（Requirements）
6. アーキテクチャ設計（Architecture）
7. 詳細設計（Detailed Design）
8. 実装（Implementation）
9. 統合（Integration）
10. 検証・妥当性確認（Verification & Validation）
11. リリース・移行（Release & Transition）
12. 運用（Operation）
13. 保守・改善（Maintenance & Evolution）
14. 評価・継続的改善（Evaluation & Improvement）
15. 廃止・移行完了（Retirement）

上記と既存文書1の定義が異なる場合は、既存文書1を優先して差分を明示してください。

各工程について、必要なProcess / Activity / Taskを網羅的に定義してください。

---

## 6. 横断プロセスの整備

工程内の活動だけでなく、ライフサイクル全体に適用される横断プロセスを定義してください。

既存文書4・6との整合性を確認したうえで、以下の20領域を基礎として整理してください。

1. ガバナンス基盤管理
2. 意思決定管理
3. 組織・責任・権限管理
4. 変更管理
5. 承認管理
6. 品質管理
7. リスク管理
8. 構成管理
9. コンプライアンス・セキュリティガバナンス
10. ゲート・リリース統制
11. 証跡・監査管理
12. 監視・継続的改善管理
13. 要求・トレーサビリティ管理
14. アーキテクチャ・設計統制
15. 実装・コード品質管理
16. テストエンジニアリング管理
17. データ・情報ライフサイクル管理
18. インフラ・プラットフォーム・DevOps管理
19. サービス信頼性・運用エンジニアリング管理
20. AI駆動開発・AIエージェント統制

これらをそのまま独立したプロセスとして採用するのではなく、既存文書との重複や責務の重なりを検証し、正式な横断プロセス体系に整理してください。

各横断プロセスについても、Process / Activity / Taskを定義してください。

工程内Processと横断Processの責務が重複する場合は、実行責任と統制責任を区別し、関係を明示してください。

---

## 7. ID体系

既存文書にID体系がある場合は、それを優先してください。

既存体系がない、または不十分な場合は、以下を候補として検討してください。

### 工程内プロセス

- Phase ID：`ADLC-05`
- Process ID：`ADLC-05-P01`
- Activity ID：`ADLC-05-P01-A01`
- Task ID：`ADLC-05-P01-A01-T001`

### 横断プロセス

- Cross-cutting Process ID：`XPROC-04`
- Activity ID：`XPROC-04-A01`
- Task ID：`XPROC-04-A01-T001`

IDは一意であり、安定的で、機械的に参照できるものとしてください。

IDの意味、採番規則、変更・廃止時の扱い、再利用禁止ルールを定義してください。

既存IDとの衝突がないか必ず確認してください。

---

## 8. Process / Activity / Taskの定義属性

各階層について、必要な管理属性を設計してください。

### 8.1 Process属性

最低限、次の属性を検討してください。

- Process ID
- Process Name
- Process Name（日本語）
- 所属Phase
- Process Type（工程内／横断）
- Purpose
- Description
- Scope
- Trigger
- Preconditions
- Inputs
- Activities
- Outputs
- Related Artifacts
- Responsible Role
- Accountable Role
- Consulted Roles
- Informed Roles
- Related Processes
- Dependencies
- Controls
- Quality Criteria
- Completion Criteria
- Applicable Conditions
- Tailoring Rules
- Automation Potential
- AI Applicability
- References
- Status

### 8.2 Activity属性

最低限、次の属性を検討してください。

- Activity ID
- Activity Name
- Parent Process ID
- Purpose
- Description
- Trigger
- Preconditions
- Inputs
- Tasks
- Outputs
- Related Artifacts
- Responsible Role
- Related Processes
- Dependencies
- Quality Criteria
- Completion Criteria
- Applicable Conditions
- References

### 8.3 Task属性

最低限、次の属性を検討してください。

- Task ID
- Task Name
- Parent Activity ID
- Purpose
- Description
- Execution Steps
- Inputs
- Outputs
- Deliverables
- Responsible Role
- Supporting Roles
- Preconditions
- Dependencies
- Acceptance Criteria
- Definition of Done
- Evidence
- Applicable Conditions
- Automation Potential
- AI Applicability
- References

属性は必要に応じて追加・統合してください。

すべての属性をすべての階層に機械的に適用する必要はありません。階層ごとに適切な情報粒度を定義してください。

---

## 9. 成果物カタログとの連携

文書3との整合性を必ず確保してください。

各Process / Activity / Taskについて、次を明確にしてください。

- 入力成果物
- 出力成果物
- 参照成果物
- 更新対象成果物
- 承認対象成果物
- 証跡
- 成果物の作成・更新責任
- 成果物間の依存関係

成果物の定義そのものは原則として文書3に集約し、文書2では成果物IDを参照してください。

文書3に存在しない成果物が必要な場合は、新規候補として識別し、追加の必要性を示してください。

成果物IDを推測で作成しないでください。

---

## 10. ガバナンス・品質・完了基準との連携

文書4・5との整合性を確保してください。

各Process / Activity / Taskについて、必要に応じて以下を関連付けてください。

- ガバナンス上の統制
- 意思決定
- 承認
- 変更管理
- リスク管理
- 品質管理
- 構成管理
- セキュリティ管理
- 監査証跡
- Phase Gate
- Definition of Done
- Acceptance Criteria
- 完了判定責任者

完了条件は、単に「作業を実施した」ではなく、成果物・品質・証跡によって客観的に判定できるものとしてください。

文書5に定義された工程完了基準やゲート条件と矛盾しないようにしてください。

---

## 11. 技術標準との連携

文書6との整合性を確認してください。

少なくとも以下の技術領域を対象として、必要なProcess / Activity / Taskの不足がないか検証してください。

- 要求エンジニアリング
- アーキテクチャ設計
- ソフトウェア設計
- API設計
- UI/UX設計
- データ設計
- セキュリティ設計
- プライバシー設計
- コーディング
- コードレビュー
- 静的解析
- ビルド
- CI/CD
- テスト設計
- 単体テスト
- 結合テスト
- システムテスト
- 受入テスト
- 性能・負荷テスト
- セキュリティテスト
- アクセシビリティテスト
- デプロイ
- インフラストラクチャ管理
- 構成管理
- データ移行
- 運用監視
- ログ・メトリクス・トレース
- インシデント管理
- 問題管理
- 脆弱性管理
- バックアップ・リストア
- 災害復旧
- 保守・技術的負債管理
- AI駆動開発・AIエージェント利用管理

文書6の技術規約そのものを文書2に重複記載するのではなく、実施プロセスと技術規約の関係を整理してください。

---

## 12. 標準規格・ベストプラクティスとの照合

必要に応じて、以下の標準・フレームワークを参照してください。

- ISO/IEC/IEEE 12207：ソフトウェアライフサイクルプロセス
- ISO/IEC/IEEE 15288：システムライフサイクルプロセス
- ISO/IEC/IEEE 29148：要求エンジニアリング
- ISO/IEC/IEEE 42010：アーキテクチャ記述
- ISO/IEC/IEEE 29119：ソフトウェアテスト
- ISO/IEC 25010：システム・ソフトウェア品質モデル
- ISO 9001：品質マネジメント
- ISO/IEC 27001・27002・27005：情報セキュリティ
- NIST SSDF
- NIST Cybersecurity Framework
- OWASP SAMM
- OWASP ASVS
- ITIL
- COBIT
- Scrum Guide
- DORAのソフトウェアデリバリ指標・プラクティス

各標準の適用範囲を考慮し、必要な場合は最新版・正式な名称・適用可能性を確認してください。

標準規格の要求事項と推奨プラクティスを混同しないでください。

---

## 13. 更新作業の進め方

次の順序で実施してください。

### Step 1：入力資料の確認

文書0〜6および追加参考資料をすべて読み込み、内容・構造・定義・参照関係を把握する。

### Step 2：現行文書2の構造分析

現行文書2の章構成、ID体系、定義済みProcess / Activity / Task、属性、関連付けを抽出する。

### Step 3：差分・課題分析

以下を整理する。

- 不足している工程
- 不足しているProcess
- 不足しているActivity
- 不足しているTask
- 重複定義
- 責務の曖昧さ
- IDの不整合
- 成果物との関連不足
- ガバナンスとの関連不足
- 完了基準との関連不足
- 技術標準との関連不足
- 横断プロセスの不足
- 適用条件・テーラリングの不足

### Step 4：更新設計

文書2の新しい章構成、マスタ構造、ID体系、属性、関連付け方針を設計する。

この段階で、既存体系からの変更点とその理由を整理する。

### Step 5：Process Masterの構築

全工程内Processおよび横断Processを網羅的に定義する。

### Step 6：Activity Masterの構築

各Processを構成するActivityを網羅的に定義する。

### Step 7：Task Masterの構築

各Activityを構成する実行可能なTaskを具体的に定義する。

Taskは抽象的な見出しだけにせず、実施内容・入力・出力・完了条件が判断できる粒度とする。

### Step 8：関連マスタとの連携

成果物、ロール、統制、品質基準、ゲート、証跡、依存関係、技術標準との関係を整理する。

### Step 9：整合性・網羅性検証

文書0〜6との整合性、IDの一意性、階層の完全性、成果物参照、責務の重複、完了条件の整合性を検証する。

### Step 10：更新版の完成

Markdown形式で、文書2の完成版を作成する。

---

## 14. 品質検証基準

完成版は、最低限、次の条件を満たしてください。

1. 全工程をカバーしている。
2. 工程内Processが体系的に定義されている。
3. 横断Processが体系的に定義されている。
4. 各Processに必要なActivityが定義されている。
5. 各Activityに実行可能なTaskが定義されている。
6. IDが一意である。
7. 親子関係に欠落がない。
8. Process / Activity / Taskの粒度が一貫している。
9. 入力・出力が明確である。
10. 成果物カタログとの参照関係が整合している。
11. 責任者・実行者・承認者が適切に定義されている。
12. 完了条件が客観的に判定可能である。
13. ガバナンス・品質・リスク・セキュリティを考慮している。
14. 技術標準との関係が明確である。
15. 工程間・プロセス間の依存関係が明確である。
16. 適用条件・テーラリング方針が定義されている。
17. アジャイル・ウォーターフォール・ハイブリッドに対応できる。
18. 自動化・AI活用の適用可能性を考慮している。
19. 重複・矛盾・孤立した定義がない。
20. 文書0〜6の標準体系全体と整合している。

不明な情報や、入力資料だけでは確定できない事項は、推測で埋めずに「要確認」「提案」「未確定」などとして識別してください。

---

## 15. 最終成果物

以下を提出してください。

### 成果物A：更新版Markdown

`2.application-development-process-catalog.md` の完全版。

差分の断片ではなく、既存文書2を置き換えられる全体版を作成してください。

### 成果物B：更新内容・変更理由一覧

- 追加した定義
- 変更した定義
- 統合・廃止した定義
- ID変更の有無
- 変更理由
- 関連する文書0〜6
- 影響範囲

### 成果物C：整合性検証結果

文書0〜6との整合性について、確認結果と未解決事項をまとめてください。

### 成果物D：未確定事項・改善提案

入力資料だけでは決められない事項、追加で検討すべき事項、今後の標準文書の更新が必要な事項を整理してください。

---

## 16. 重要な作業上の注意

- 参考資料をそのままコピーして完成としない。
- 既存文書の定義を十分に確認せず、IDや名称を変更しない。
- Process / Activity / Taskを過度に抽象化しない。
- 反対に、実装手順レベルまで細分化しすぎない。
- 工程内プロセスと横断プロセスの責務を明確にする。
- 成果物の定義を文書2に重複させない。
- ガバナンス規約・技術規約・完了基準を文書2に重複記載しない。
- 各標準文書の責務と境界を維持する。
- 網羅性だけでなく、実際の開発現場で利用・管理できる構造にする。
- 変更内容を説明可能・追跡可能にする。
- 最終成果物はMarkdownとして、そのままリポジトリに配置できる品質にする。

**最終的なゴールは、文書2を、文書0〜6と一貫したアプリケーション開発標準体系の中核となる、正式かつ実用的なProcess / Activity / Taskマスタに仕上げることです。**

まず資料を確認・分析し、その後に更新版を作成してください。資料確認を省略して、いきなり完成版を書き始めないでください。