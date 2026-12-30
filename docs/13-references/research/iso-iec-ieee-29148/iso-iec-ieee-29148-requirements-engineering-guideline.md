# **ISO/IEC/IEEE 29148 実践ガイドライン**

**Requirements Engineering（要求工学）を体系的に実践するためのガイドライン**として整理します。

ISO/IEC/IEEE 29148 は、ソフトウェア開発における要求定義だけを扱う規格ではありません。システム・ソフトウェアのライフサイクル全体を対象として、要求の定義、分析、仕様化、検証、妥当性確認、管理などを体系化する重要な規格です。

特に、次の活動の基盤になります。

- ステークホルダー要求の抽出・整理
- 利用者要求・業務要求の定義
- システム要求の定義
- ソフトウェア要求の定義
- 機能要求・非機能要求の仕様化
- 要求間のトレーサビリティ
- 要求の品質評価
- 要求の変更・構成管理
- 要求から設計・実装・テストへの展開

今回のガイドラインでは、規格の概要を説明するだけでなく、実際の開発標準として採用できるように、要求情報の構造、成果物、管理方法、レビュー方法、他のISO規格との関係まで整理します。

なお、ISO規格の正式な本文は著作権で保護されています。以下は公開されている規格情報や関連資料に基づく独自の実践ガイドであり、規格本文の転載や公式逐条解説ではありません。

## **1. 規格の基本情報と最新状況**

### **1.1 ISO/IEC/IEEE 29148 とは**

正式名称：

**ISO/IEC/IEEE 29148:2018 — Systems and software engineering — Life cycle processes — Requirements engineering**

日本語では、次のように理解できます。

「システム及びソフトウェアのライフサイクルプロセス — 要求工学」

| 項目    | 内容                             |
| ----- | ------------------------------ |
| 規格番号  | ISO/IEC/IEEE 29148             |
| 現行発行版 | 2018 Edition 2                 |
| 発行年月  | 2018年11月                       |
| 対象    | システム、ソフトウェア、サービス               |
| 主な目的  | 要求工学プロセスと要求関連成果物の標準化           |
| 関連規格  | ISO/IEC/IEEE 15288、12207、15289 |
| 旧版    | ISO/IEC/IEEE 29148:2011        |
| 主管    | ISO/IEC JTC 1/SC 7             |

ISO、IEC、IEEEの共同規格です。要求工学のプロセスだけでなく、要求そのものの品質、要求情報の構造、成果物の内容まで対象にしている点が重要です。

[image](https://www.google.com/s2/favicons?domain=https://www.iso.org\&sz=32)

Requirements engineering+2



### **1.2 2026年12月19日時点の改訂状況**



現行の発行規格：2018版

第3版：改訂作業中



今回の調査で重要な情報が確認できました。

| 項目            | 状況                                  |
| ------------- | ----------------------------------- |
| 29148:2018    | 発行済み                                |
| 2018版の確認      | 2024年に定期レビューで確認                     |
| 第3版           | DIS（Draft International Standard）段階 |
| DIS登録         | 2026年7月                             |
| 投票終了          | 2026年12月8日                          |
| 2026年12月19日時点 | 投票終了後の次段階への移行判断中                    |
| 正式発行          | 未発行                                 |

ISO公式情報によれば、2018版は2024年に確認され、現在も有効な発行版です。一方、第3版のDISは2018版を置き換える予定として登録されています。

[image](https://www.google.com/s2/favicons?domain=https://www.iso.org\&sz=32)

Requirements engineering+2



**実務上の推奨**

- 現在の開発標準は29148:2018を基準に策定する。
- 次期版の変更に備え、規格番号だけでなく版数を記録する。
- DISの内容を確定した要求として扱わない。
- 第3版が正式発行された段階で、差分分析と標準改訂を実施する。

### **1.3 この規格が重要な理由**

29148の本質は、要求を単なる文章として扱わないことです。

要求は、次のような一連の工学的情報として扱います。

## **要求工学の全体像**

**ステークホルダーのニーズ**

解決したい問題・期待する価値・制約

**ステークホルダー要求**

Stakeholder Requirements

**システム要求**

System Requirements

**ソフトウェア要求**

Software Requirements

**設計・実装・テスト**

要求を実現し、その充足を確認する

各段階は一方向のウォーターフォールではなく、反復・再分析・フィードバックを伴います。

重要なのは、上位のニーズから下位の要求まで、なぜその要求が存在するのかを説明できることです。

また、要求から設計、実装、テストへと、どのように実現・検証されるのかを追跡できなければなりません。

## **2. ISO/IEC/IEEE 29148 の目的と適用範囲**

### **2.1 規格が対象とするもの**

29148の適用範囲は大きく5つに分けられます。

| 分野     | 内容              |
| ------ | --------------- |
| 要求プロセス | 要求を作成するための工学的活動 |
| 要求定義   | 必要な要求の識別・分析・仕様化 |
| 要求品質   | 良い要求の構造・特性・属性   |
| 要求成果物  | 要求関連情報項目とその内容   |
| 要求管理   | 要求の追跡・維持・変更管理   |

システム、ソフトウェア、ハードウェア、サービスを含む幅広い対象に適用できます。特定の開発手法や規模に限定されません。

[image](https://www.google.com/s2/favicons?domain=https://www.iso.org\&sz=32)

Requirements engineering+1



### **2.2 要求工学と要求管理の違い**

この2つは混同しないことが重要です。

**Requirements Engineering（要求工学）**

要求を発見し、分析し、定義し、検証・妥当性確認する活動です。

**Requirements Management（要求管理）**

定義された要求をライフサイクル全体で識別し、維持し、追跡し、変更を管理する活動です。

| 要求工学       | 要求管理          |
| ---------- | ------------- |
| ニーズを発見する   | 要求を識別する       |
| 要求を分析する    | 要求を維持する       |
| 要求を仕様化する   | 要求の変更を管理する    |
| 要求の品質を確認する | 要求の状態を追跡する    |
| 要求を妥当性確認する | トレーサビリティを維持する |

両者は独立した工程ではなく、継続的に連携する必要があります。

### **2.3 要求工学の主要プロセス**

実践上は、以下のプロセスに分けて運用すると管理しやすくなります。

1. 要求工学の計画
2. ステークホルダーの識別
3. 要求の抽出（Elicitation）
4. 要求の分析（Analysis）
5. 要求の定義・仕様化（Specification）
6. 要求の検証（Verification）
7. 要求の妥当性確認（Validation）
8. 要求の合意・承認
9. 要求のトレーサビリティ管理
10. 要求の変更・維持管理

これらは固定的な順序ではなく、反復的に実施します。

## **3. 要求の階層構造と分類**

要求を適切に使いこなすには、要求の種類と階層を明確にする必要があります。

### **3.1 要求の階層**

以下を基本モデルとして採用することを推奨します。

| 階層 | 要求の種類                    | 主な内容          |
| -- | ------------------------ | ------------- |
| L0 | Business / Mission Needs | 事業・ミッション上のニーズ |
| L1 | Stakeholder Requirements | ステークホルダー要求    |
| L2 | System Requirements      | システム要求        |
| L3 | Subsystem Requirements   | サブシステム要求      |
| L4 | Software Requirements    | ソフトウェア要求      |
| L5 | Component Requirements   | コンポーネント要求     |

ただし、これは29148の固定的な階層番号ではありません。システム構造やプロジェクトの分割方法に応じて定義します。

例えば、一般的な業務アプリケーションでは、次のように整理できます。

**Business Needs**

業務上の問題・経営上の目的

**Stakeholder Requirements**

利用者・運用者・管理者・外部関係者の要求

**System Requirements**

業務アプリケーション全体に対する要求

**Software Requirements**

ソフトウェア要求

**External Requirements**

外部システム・運用等の要求

**Software Component Requirements**

モジュール・API・データ・UIなどへの要求配分

注意点として、システム要求とソフトウェア要求は必ずしも一対一ではありません。

- 1つのシステム要求から複数のソフトウェア要求が導出される。
- 複数のシステム要求から1つのソフトウェア要求が導出される。
- システム要求の一部は、人間、運用手順、ハードウェアなどで実現される。
- ソフトウェア要求には、システム要求を具体化したものだけでなく、ソフトウェア固有の制約なども含まれる。

したがって、トレーサビリティは単純な親子のツリーではなく、多対多のグラフとして管理することが適切です。

### **3.2 要求の種類**

要求は、次のように分類すると実務上扱いやすくなります。

| 分類              | 内容         | 例            |
| --------------- | ---------- | ------------ |
| Functional      | 機能要求       | 顧客情報を登録できる   |
| Performance     | 性能要求       | 検索応答時間       |
| Usability       | 使用性要求      | 操作の分かりやすさ    |
| Reliability     | 信頼性要求      | 障害からの復旧      |
| Availability    | 可用性要求      | サービス稼働率      |
| Security        | セキュリティ要求   | 認証・認可        |
| Safety          | 安全性要求      | 危険状態の防止      |
| Maintainability | 保守性要求      | 変更容易性        |
| Portability     | 移植性要求      | 実行環境の互換性     |
| Compatibility   | 互換性要求      | 外部システムとの連携   |
| Interface       | インターフェース要求 | API・通信仕様     |
| Data            | データ要求      | データ形式・保持期間   |
| Constraint      | 制約要求       | 技術・法令・規制     |
| Operational     | 運用要求       | 監視・バックアップ    |
| Environmental   | 環境要求       | OS・ブラウザ・実行環境 |

この分類は29148の正式な要求分類をそのまま転記したものではなく、規格の考え方とソフトウェア開発実務を組み合わせた推奨分類です。

特に非機能要求については、単に「非機能」という一つの箱にまとめず、品質特性や制約の種類を識別することを推奨します。

### **3.3 機能要求と非機能要求の違い**

例えば、顧客検索機能を考えます。

**機能要求**

- 利用者は顧客番号で顧客を検索できる。
- 利用者は顧客名で顧客を検索できる。
- システムは検索結果を一覧表示する。

**非機能要求**

- 検索処理は規定の負荷条件で所定の応答時間を満たす。
- 検索結果は権限に応じて表示範囲を制限する。
- 検索処理の監査記録を規定期間保存する。

重要なのは、機能と品質を別々に考えながら、同じ機能に対する品質要求を関連付けることです。

## **4. 良い要求の品質特性**

29148を実践するうえで、最も重要な部分の一つです。

要求は、文章として成立しているだけでは不十分です。

「正しいシステムを構築できる要求」になっているかを評価する必要があります。

### **4.1 個々の要求に求められる特性**

29148:2018で示される要求の特性を中心に、実務で使用するチェック項目に整理します。

| 特性          | 意味    | 確認事項                  |
| ----------- | ----- | --------------------- |
| Necessary   | 必要性   | 上位ニーズを満たすために必要か       |
| Appropriate | 適切性   | 適切な要求階層に定義されているか      |
| Unambiguous | 曖昧でない | 複数の解釈ができないか           |
| Complete    | 完全性   | 判断に必要な条件が揃っているか       |
| Singular    | 単一性   | 1つの要求に複数の要求を詰め込んでいないか |
| Feasible    | 実現可能性 | 技術・コスト・期間上実現できるか      |
| Verifiable  | 検証可能性 | 試験・分析・検査などで確認できるか     |
| Correct     | 正確性   | ステークホルダーの意図に合っているか    |
| Conforming  | 規約適合性 | 定義された記述規約に従っているか      |

これらは単なる文章校正の観点ではありません。

要求が設計・実装・テストに使用できるかを判断するための品質特性です。

[image](https://www.google.com/s2/favicons?domain=https://standards.ieee.org\&sz=32)

IEEE Standards Association+1



### **4.2 要求集合に求められる特性**

個々の要求が適切でも、要求全体に矛盾があれば、良い仕様にはなりません。

要求集合についても評価します。

| 特性             | 意味               |
| -------------- | ---------------- |
| Complete       | 対象範囲の必要な要求が揃っている |
| Consistent     | 要求間に矛盾がない        |
| Feasible       | 要求全体として実現可能      |
| Comprehensible | 関係者が理解できる        |
| Validatable    | システムとして妥当性確認できる  |
| Verifiable     | 要求の充足を確認できる      |
| Traceable      | 要求の由来・展開先を追跡できる  |

個々の要求の品質評価と、要求集合の品質評価を分離して実施することが重要です。

### **4.3 要求の悪い例と改善例**

#### **例1：曖昧な要求**

悪い例

**曖昧性**

「システムは高速に検索できること。」

改善例

**測定可能性**

「システムは、指定された負荷条件において、顧客検索要求の95パーセンタイル応答時間を2秒以内とする。」

改善例では、さらに次の条件を定義する必要があります。

- 負荷条件
- 同時利用者数
- 検索対象データ件数
- 計測開始・終了点
- 測定環境
- 測定方法

#### **例2：複数の要求を含む文章**

悪い例

「システムは顧客を登録し、更新し、削除でき、変更履歴を保存すること。」

改善例

- REQ-CUST-001：システムは顧客情報を登録できる。
- REQ-CUST-002：システムは登録済み顧客情報を更新できる。
- REQ-CUST-003：システムは顧客情報を削除できる。
- REQ-CUST-004：システムは顧客情報の変更履歴を保存する。

ただし、削除の物理削除・論理削除、履歴保存の対象・期間・保存内容などは別途明確にします。

#### **例3：実装方法を不必要に指定している要求**

悪い例：

「システムはデータをSQL Serverに保存すること。」

これは、SQL Serverの採用が必須制約なのか、単に実現方法の候補なのかが不明です。

改善方法：

- 技術選択が制約であれば、制約の根拠と適用範囲を記録する。
- 技術選択が未確定なら、データ永続化に必要な振る舞いや品質を要求として定義する。
- 採用技術はアーキテクチャや設計上の意思決定として管理する。

### **4.4 要求記述の標準テンプレート**

実務では、次の構造を標準にすることを推奨します。

```
[対象] は、
[条件・状況] において、
[要求される動作・性質] を
[測定可能な条件・基準] で満たさなければならない。
```

英語の要求文では、義務を表す表現として `shall` を使用する方式が有効です。

```
The system shall ...

The system shall provide ...

The system shall maintain ...

The system shall reject ...

The system shall record ...
```

日本語では「〜しなければならない」を基本とし、要求と説明・推奨・目標を明確に区別します。

### **4.5 曖昧な表現の禁止・制限**

以下の表現は、そのまま要求に使用しないことを推奨します。

| 表現         | 問題         |
| ---------- | ---------- |
| 高速に        | 速度の基準が不明   |
| 十分に        | 十分の判断基準が不明 |
| 適切に        | 適切性の判断者が不明 |
| 必要に応じて     | 条件が不明      |
| 可能な限り      | 達成基準が不明    |
| 通常の場合      | 通常の定義が不明   |
| ユーザーフレンドリー | 評価基準が不明    |
| 安全に        | 安全性の条件が不明  |
| 迅速に        | 時間的基準が不明   |
| など         | 対象範囲が不明    |

禁止語リストだけで品質を保証することはできません。

例えば「適切に」という単語がなくても、要求の内容が曖昧である場合があります。

したがって、機械的な文章チェックと人間による意味的なレビューを組み合わせます。

## **5. 要求の属性設計**

要求を文章だけで管理するのは推奨しません。

要求には、その要求を管理・分析・追跡するための属性を持たせます。

### **5.1 要求の基本属性**

以下を標準属性として推奨します。

| 属性                    | 内容       | 必須    |
| --------------------- | -------- | ----- |
| Requirement ID        | 一意識別子    | 必須    |
| Requirement Name      | 要求名称     | 推奨    |
| Requirement Statement | 要求本文     | 必須    |
| Requirement Type      | 要求種別     | 必須    |
| Requirement Level     | 要求階層     | 必須    |
| Description           | 補足説明     | 推奨    |
| Rationale             | 要求の根拠・理由 | 必須    |
| Source                | 要求の出典    | 必須    |
| Parent Requirement    | 上位要求     | 該当時必須 |
| Stakeholder           | 関係者      | 必須    |
| Priority              | 優先度      | 必須    |
| Status                | 要求の状態    | 必須    |
| Verification Method   | 検証方法     | 必須    |
| Acceptance Criteria   | 合格基準     | 必須    |
| Verification Level    | 検証対象レベル  | 推奨    |
| Owner                 | 要求責任者    | 必須    |
| Version               | バージョン    | 必須    |
| Created At            | 作成日時     | 必須    |
| Updated At            | 更新日時     | 必須    |

### **5.2 追加を強く推奨する属性**

大規模・長期開発では、以下も管理することを推奨します。

| 属性                      | 用途         |
| ----------------------- | ---------- |
| Assumption              | 前提条件       |
| Constraint              | 関連制約       |
| Dependency              | 依存関係       |
| Risk                    | 要求に関係するリスク |
| Rationale Evidence      | 根拠資料       |
| Derivation Type         | 要求の導出方法    |
| Allocation              | 割当先        |
| Verification Case       | 検証ケース      |
| Validation Evidence     | 妥当性確認の証拠   |
| Change History          | 変更履歴       |
| Baseline                | ベースライン     |
| Confidence              | 要求内容の確信度   |
| Criticality             | 重要度・重大性    |
| Volatility              | 変更されやすさ    |
| Security Classification | 情報分類       |
| Regulatory Reference    | 法令・規制との関係  |

特に、要求の根拠と導出元は重要です。

「なぜこの要求が必要なのか」を説明できなければ、要求の変更や削除を適切に判断できません。

### **5.3 要求IDの設計**

例えば、次のような形式を推奨します。

```
REQ-BIZ-001       業務要求
REQ-STR-001       ステークホルダー要求
REQ-SYS-001       システム要求
REQ-SW-001        ソフトウェア要求
REQ-NFR-PERF-001  性能要求
REQ-NFR-SEC-001   セキュリティ要求
REQ-INT-001       インターフェース要求
REQ-DATA-001      データ要求
```

IDには、以下のルールを適用します。

1. 要求IDは一意であること。
2. 一度発行したIDを再利用しないこと。
3. 要求本文が変更されてもIDは原則維持すること。
4. 削除した要求のIDを再利用しないこと。
5. 要求の統合・分割では、旧IDとの関係を記録すること。
6. IDに可変情報を過剰に含めないこと。

要求の階層や分類が変わる可能性があるため、IDそのものを分類体系に強く依存させない設計も検討してください。

## **6. 要求工学の実践プロセス**

ここでは、29148の要求工学を実際の開発プロセスに組み込むための方法を説明します。

### **6.1 Phase 1：要求工学の計画**

要求を定義する前に、要求工学の実施方針を決めます。

決めるべき事項：

- 対象システム
- 対象範囲
- ステークホルダー
- 要求階層
- 要求分類
- 要求記述規約
- 要求ID規約
- 要求管理方法
- レビュー方法
- 承認方法
- トレーサビリティ方針
- 変更管理方針
- 要求ベースラインの設定方法

成果物：

`Requirements Management Plan`

または、開発標準の一部として定義します。

### **6.2 Phase 2：ステークホルダーの識別**

要求を抽出する前に、関係者を洗い出します。

例：

| ステークホルダー    | 主な関心         |
| ----------- | ------------ |
| 経営者         | 投資対効果・事業目標   |
| 業務責任者       | 業務プロセス・業務ルール |
| エンドユーザー     | 操作・機能        |
| システム管理者     | 運用・監視        |
| 開発者         | 技術的実現可能性     |
| 保守担当者       | 保守・障害対応      |
| セキュリティ担当者   | 情報保護         |
| 監査担当者       | 監査証跡         |
| 外部システム管理者   | インターフェース     |
| 法務・コンプライアンス | 法令・規制        |

ここで重要なのは、ユーザーだけをステークホルダーと考えないことです。

運用・保守・監査・セキュリティ・廃棄など、ライフサイクル全体に関わる関係者を含めます。

### **6.3 Phase 3：要求の抽出**

要求抽出には、複数の技法を組み合わせます。

| 技法         | 用途               |
| ---------- | ---------------- |
| インタビュー     | 個別の要求・問題の把握      |
| ワークショップ    | 関係者間の合意形成        |
| アンケート      | 多数の利用者から情報収集     |
| 業務分析       | 現行業務と改善要求の把握     |
| 文書分析       | 既存仕様・規則・契約の分析    |
| 観察         | 実際の業務・利用状況の把握    |
| プロトタイプ     | 未確定要求の具体化        |
| ユースケース     | 利用者とシステムの相互作用の分析 |
| シナリオ分析     | 状況別の動作・例外の分析     |
| インターフェース分析 | 外部システムとの接続要求     |
| リスク分析      | 安全・セキュリティ等の要求抽出  |

特に、利用者が自分の要求を正確に言語化できるとは限りません。

そのため、単純に「何が必要ですか」と質問するだけでは不十分です。

現状の業務、問題、目的、例外ケース、将来の変化などを分析する必要があります。

### **6.4 Phase 4：要求分析**

抽出した要求を、そのまま仕様にしてはいけません。

以下の観点から分析します。

- 重複
- 矛盾
- 曖昧性
- 不完全性
- 実現可能性
- 必要性
- 優先度
- 依存関係
- 制約
- リスク
- 要求の粒度
- 要求の階層
- 要求の分類
- ステークホルダー間の対立

特に、要求の矛盾は早期に解決する必要があります。

例えば、

- A部門：全利用者が全顧客情報を閲覧できること。
- B部門：利用者は担当顧客情報のみ閲覧できること。

この2つは単純に両方を採用できません。

アクセス権限、業務上の必要性、セキュリティ方針を分析し、合意形成を行います。

### **6.5 Phase 5：要求の仕様化**

分析した要求を、定められた形式で仕様化します。

主な作業：

1. 要求IDの発行
2. 要求本文の記述
3. 要求種別の設定
4. 要求階層の設定
5. 根拠・理由の記録
6. 上位要求との関連付け
7. 優先度の設定
8. 検証方法の定義
9. 受入基準の定義
10. ステークホルダーの確認

要求は、単なる文章だけではなく、モデルや図表によって補足することも重要です。

例えば、

- ユースケース図
- アクティビティ図
- 状態遷移図
- シーケンス図
- データモデル
- コンテキスト図
- インターフェース図

などを利用します。

### **6.6 Phase 6：要求の検証（Verification）**

検証では、要求が適切な形式・品質を備えているかを確認します。

代表的な確認方法：

- レビュー
- インスペクション
- チェックリスト
- 静的分析
- 要求間の整合性分析
- トレーサビリティ分析
- モデル分析

ここで確認するのは、主として「要求が正しく記述されているか」です。

### **6.7 Phase 7：要求の妥当性確認（Validation）**

妥当性確認では、定義した要求がステークホルダーの本来のニーズを満たしているかを確認します。

例えば、

「仕様書として正しく書かれているが、実際の業務では使い物にならない」

という問題を防ぎます。

代表的な方法：

- ステークホルダーレビュー
- プロトタイプ評価
- シナリオ評価
- 業務フローによる確認
- 利用者による評価
- 運用シミュレーション
- 受入条件の確認

29148では、VerificationとValidationを区別して扱うことが重要です。

[image](https://www.google.com/s2/favicons?domain=https://www.iso.org\&sz=32)

ISO+1



### **6.8 Phase 8：承認とベースライン**

要求がレビュー・妥当性確認されたら、関係者の合意を得ます。

推奨する状態管理：

```
DRAFT
  ↓
IN_REVIEW
  ↓
REVIEWED
  ↓
APPROVED
  ↓
BASELINED
```

変更が発生した場合：

```
BASELINED
  ↓
CHANGE_REQUESTED
  ↓
IMPACT_ANALYSIS
  ↓
APPROVED / REJECTED
  ↓
UPDATED
  ↓
RE_BASELINED
```

承認とベースラインは別の概念です。

- APPROVED：要求の内容が承認された。
- BASELINED：構成管理対象として正式な基準版になった。

この違いを明確にすることを推奨します。

## **7. 要求関連成果物（Information Items）**

29148の重要な特徴は、要求を作成するプロセスだけでなく、その結果として作成する情報項目についても扱う点です。

ここでは実務向けに成果物を整理します。

### **7.1 主要成果物**

| 成果物                                    | 略称     | 目的           |
| -------------------------------------- | ------ | ------------ |
| Concept of Operations                  | ConOps | システムの運用構想    |
| Operational Concept                    | OpsCon | 運用の具体的な概念    |
| Stakeholder Requirements Specification | StRS   | ステークホルダー要求仕様 |
| System Requirements Specification      | SyRS   | システム要求仕様     |
| Software Requirements Specification    | SRS    | ソフトウェア要求仕様   |
| Interface Requirements Specification   | IRS    | インターフェース要求仕様 |
| Requirements Traceability Matrix       | RTM    | 要求の追跡        |
| Requirements Management Plan           | RMP    | 要求管理計画       |

ここで注意したいのは、これらの略称・成果物名称が実務で使われることと、すべてを独立した文書として作成することは別だという点です。

29148では情報項目の内容が扱われますが、プロジェクトの特性に応じて文書の構成や情報の保持方法を決めます。

### **7.2 ConOps：Concept of Operations**

![Concept of Operations](images/G-_vg5uwmpd8pQJ1HRluDpP76cWoOiidn01siGN2rXqIkgxdFM7C2xJnYv0pGIerlugeQEdmRxWGwUHz46orq4R6W8OG8zVCEvyQ299vEtGBF4sY7uIfjHPykfiobWYKmSG6gliA89RPrkCpACy8De7zV.jpg)

[linkedin.com](https://www.linkedin.com/pulse/concept-operations-glen-alleman?utm_source=chatgpt.com)

ConOpsでは、システムをどのような目的・環境・運用構想で使用するかを説明します。

主な記載内容：

1. システムの目的
2. 背景・必要性
3. システムの概要
4. 運用環境
5. 利用者・運用者
6. 運用シナリオ
7. システム境界
8. 外部システムとの関係
9. 制約条件
10. ライフサイクル上の考慮事項

ConOpsは要求を定義するための重要な入力になります。

### **7.3 OpsCon：Operational Concept**

OpsConでは、システムを実際にどのように運用するかを具体化します。

例えば、

- システムの起動
- 通常運用
- 異常発生
- 障害対応
- 復旧
- 保守
- バックアップ
- システム停止

などをシナリオとして整理します。

ConOpsとOpsConの使い分けは、プロジェクトの文書体系で明確にしてください。名称の運用には組織・プロジェクトによる違いがあります。

### **7.4 StRS：Stakeholder Requirements Specification**

ステークホルダーが求める能力や特性を整理します。

主な内容：

- ステークホルダーの識別
- ステークホルダーのニーズ
- 利用環境
- 運用条件
- 利用シナリオ
- ステークホルダー要求
- 制約条件
- 優先度
- 受入条件
- 要求間の関係

StRSは、ステークホルダーの視点を維持するための重要な成果物です。

### **7.5 SyRS：System Requirements Specification**

システム全体が満たすべき要求を整理します。

主な内容：

- システムの目的
- システムの範囲
- システムの概要
- システム機能
- システム性能
- 外部インターフェース
- データ要求
- 品質要求
- 運用要求
- 制約条件
- システムの検証条件

### **7.6 SRS：Software Requirements Specification**

ソフトウェアが満たすべき要求を整理します。

主な内容：

- ソフトウェアの目的
- ソフトウェアの範囲
- ソフトウェアの機能要求
- 外部インターフェース要求
- データ要求
- 性能要求
- セキュリティ要求
- 信頼性要求
- 保守性要求
- 実行環境の制約
- 検証条件

**重要：SyRSとSRSは混同しないことを推奨します。**

例えば、システム全体のバックアップ要求は、ソフトウェアだけでなく、運用手順、ストレージ、担当者などにも関係する可能性があります。

一方、ソフトウェア内部のデータ保存処理などはSRSで具体化できます。

### **7.7 RTM：Requirements Traceability Matrix**

要求と他の成果物の関係を追跡するための情報です。

例：

| 上位要求    | 下位要求    | 設計         | テスト      |
| ------- | ------- | ---------- | -------- |
| STK-001 | SYS-001 | ARCH-001   | TEST-001 |
| SYS-001 | SW-001  | DESIGN-001 | TEST-002 |
| SYS-002 | SW-002  | DESIGN-002 | TEST-003 |

実際の管理では、1対1だけではなく、多対多の関係を表現できるようにします。

また、上位から下位だけでなく、下位から上位への逆方向の追跡も可能にします。

### **7.8 成果物の文書構成に関する推奨**

私の推奨は、要求情報を単一の巨大なSRSにすべて詰め込む方法ではありません。

情報を論理的に分割し、共通の要求データを参照する方式です。

```
requirements/
├── overview.md
├── business/
│   ├── business-needs.md
│   └── business-rules.md
├── stakeholder/
│   ├── stakeholder-register.md
│   ├── conops.md
│   ├── opscon.md
│   └── stakeholder-requirements.md
├── system/
│   ├── system-requirements.md
│   └── interface-requirements.md
├── software/
│   ├── software-requirements.md
│   ├── functional-requirements.md
│   └── quality-requirements.md
├── verification/
│   ├── verification-methods.md
│   └── acceptance-criteria.md
├── traceability/
│   └── traceability.md
└── management/
    ├── requirements-management-plan.md
    └── change-history.md
```

これは29148の公式フォルダ構成ではなく、要求情報を管理するための実践的な推奨構成です。

## **8. 要求のトレーサビリティ**

要求管理で特に重要なのがトレーサビリティです。

29148では、要求の導出元を上方向に追跡し、要求が割り当てられた下方向の対象を追跡する考え方を扱っています。

[image](https://www.google.com/s2/favicons?domain=https://www.iso.org\&sz=32)

ISO+1



### **8.1 双方向トレーサビリティ**

## **双方向トレーサビリティ**

**Business Need**

**Stakeholder Requirement**

**System Requirement**

**Software Requirement**

**Design / Implementation**

**Test / Verification Evidence**

下方向：要求の展開・実現・検証

**逆方向にも追跡可能にする**

実装・テストから、その根拠となる要求・ニーズに戻れること。

### **8.2 トレーサビリティの管理対象**

最低限、次の関係を管理します。

| From                    | To                      | 関係             |
| ----------------------- | ----------------------- | -------------- |
| Business Need           | Stakeholder Requirement | DERIVED_FROM   |
| Stakeholder Requirement | System Requirement      | DERIVED_FROM   |
| System Requirement      | Software Requirement    | DERIVED_FROM   |
| Requirement             | Design                  | REALIZED_BY    |
| Requirement             | Test Case               | VERIFIED_BY    |
| Requirement             | Acceptance Test         | VALIDATED_BY   |
| Requirement             | Risk                    | RELATED_TO     |
| Requirement             | Constraint              | CONSTRAINED_BY |
| Requirement             | Change Request          | MODIFIED_BY    |

この関係は組織のメタモデルに合わせて拡張できます。

### **8.3 トレーサビリティで検出する問題**

次のような問題を自動的に検出できる仕組みを作ると効果的です。

| 問題          | 検出方法              |
| ----------- | ----------------- |
| 根拠のない要求     | 上位要求・ニーズが存在しない    |
| 展開されていない要求  | 下位要求・実現対象が存在しない   |
| テストされていない要求 | 検証ケースが存在しない       |
| 根拠のない設計     | 関連要求が存在しない        |
| 要求の未実現      | 実現対象が存在しない        |
| 変更の影響漏れ     | 変更元から関連成果物を追跡できない |
| 不要な実装       | 上位ニーズや要求との関係がない   |

ただし、すべての要求に必ず下位要求が必要なわけではありません。

例えば、システムレベルで直接実現される要求や、外部組織・人間の運用によって実現される要求もあります。

したがって、トレーサビリティの欠落と、正当な非展開を区別する必要があります。

## **9. 要求の検証と妥当性確認の実践**

### **9.1 VerificationとValidationの違い**

この2つは、開発標準で明確に区別してください。

| 項目    | Verification   | Validation        |
| ----- | -------------- | ----------------- |
| 日本語   | 検証             | 妥当性確認             |
| 主な問い  | 要求は正しく定義されているか | 正しい要求を定義しているか     |
| 評価対象  | 要求の品質・整合性      | ニーズ・目的への適合        |
| 主な参加者 | 要求担当者・技術担当者    | ステークホルダー・利用者      |
| 主な方法  | レビュー・分析・検査     | シナリオ・プロトタイプ・利用者評価 |
| 結果    | 要求の品質確認        | 要求の妥当性確認          |

覚え方としては、

- Verification：要求を正しく作ったか。
- Validation：作るべきものを正しく定義したか。

です。

### **9.2 検証方法の選択**

要求の種類に応じて検証方法を定義します。

| 検証方法          | 適用例          |
| ------------- | ------------ |
| Inspection    | 文書・成果物の確認    |
| Analysis      | 数値・モデル・論理の分析 |
| Demonstration | 実際の動作の確認     |
| Test          | 試験による確認      |

例：

| 要求       | 検証方法                         |
| -------- | ---------------------------- |
| ログイン機能   | Test                         |
| 応答時間     | Test / Analysis              |
| データ整合性   | Test / Analysis              |
| 画面表示仕様   | Inspection / Test            |
| システム構成制約 | Inspection                   |
| 可用性      | Test / Analysis              |
| セキュリティ   | Test / Analysis / Inspection |

要求の内容に応じて複数の方法を組み合わせても構いません。

### **9.3 検証可能な要求の設計**

要求を定義するときに、同時に検証方法を検討します。

例えば、

「システムは高い可用性を実現すること。」

では検証できません。

以下のように具体化します。

```
Requirement ID: REQ-NFR-AVL-001

Statement:
The system shall maintain an availability of
at least 99.9% during the defined service period.

Verification Method:
Analysis

Acceptance Criteria:
Measured availability shall be at least 99.9%.

Measurement Period:
A defined monthly measurement period.

Evidence:
Availability measurement report.
```

ただし、可用性の計算方法、計画停止の扱い、対象コンポーネント、測定期間なども定義する必要があります。

### **9.4 要求とテストの関係**

要求は、テストケースに結び付けるだけでは十分ではありません。

以下の関係を管理することを推奨します。

```
Requirement
    |
    +-- Verification Method
    |
    +-- Verification Plan
    |
    +-- Test Case
    |
    +-- Test Procedure
    |
    +-- Test Result
    |
    +-- Verification Evidence
    |
    +-- Verification Result
```

テストに失敗した場合には、要求の不適切さなのか、設計・実装の問題なのか、テスト自体の問題なのかを分析できるようにします。

## **10. 要求変更管理**

要求は開発開始時点で確定して終わるものではありません。

事業環境、法令、技術、利用者ニーズ、設計上の制約などによって変更されます。

そのため、要求の変更管理を独立した管理活動として設計することを推奨します。

### **10.1 変更管理プロセス**

**Change Request**

変更要求の登録

**Impact Analysis**

影響範囲・コスト・リスクの分析

**Review & Decision**

承認・却下・保留

**Requirements Update**

要求・関連成果物の変更

**Verification & Re-baseline**

再レビュー・再承認・再ベースライン

### **10.2 影響分析の対象**

要求の変更では、最低限、次の対象を調べます。

| 対象         | 影響分析           |
| ---------- | -------------- |
| 上位要求       | 変更の根拠・目的       |
| 下位要求       | 導出要求への影響       |
| 業務ルール      | 業務上の変更         |
| アーキテクチャ    | 構造・技術への影響      |
| 設計         | モジュール・インターフェース |
| データ        | DB・データ構造       |
| API        | 外部インターフェース     |
| UI         | 画面・操作          |
| テスト        | テストケース・期待結果    |
| セキュリティ     | リスク・権限         |
| 運用         | 監視・保守・移行       |
| コスト・スケジュール | 工数・納期          |

トレーサビリティが適切に構築されていれば、変更の影響範囲をかなり効率的に把握できます。

### **10.3 変更履歴**

要求の変更履歴には、次の情報を残すことを推奨します。

- 変更ID
- 対象要求ID
- 変更理由
- 変更内容
- 変更前の内容
- 変更後の内容
- 影響分析結果
- 承認者
- 承認日時
- 実施者
- 関連成果物
- 適用バージョン

## **11. 関連規格・標準・ガイドライン**

29148単独で要求工学のすべてをカバーすることはできません。

実務では関連規格を組み合わせる必要があります。

特に、2026年は12207の改訂版が発行されているため、関連規格の版数を揃えて考えることが重要です。

### **11.1 最重要の関連ISO/IEC/IEEE規格**

[ISO/IEC/IEEE 15288:2023](https://images.openai.com/static-rsc-4/Mea35dK3Z6C_lmQtuo6AelKKQ550svH7v8ND9Hc_AX1g5cybbNF3awoApBMBpvdrYL8HYsx90mUTV84V8-zU6kQwMXXHzSQCOOLKHe_dlSLv4IxPZQkEglr-OqVj2WLyfz4SJjeXhbR_1VR4X1xFjTvygvPhjRcW2AnMEgXBxPE?purpose=inline)

**ISO/IEC/IEEE 15288:2023**

システムライフサイクルプロセス。

システム全体のライフサイクルと要求定義のプロセスを扱います。29148のシステム要求工学を理解するうえで最も重要な関連規格の一つです。

[image](https://www.google.com/s2/favicons?domain=https://standards.ieee.org\&sz=32)

IEEE Standards Association+1



優先度：最高

[ISO/IEC/IEEE 12207:2017 - IEC Standards - VDE Publishing House](https://images.openai.com/static-rsc-4/ppn9uGjeBpYOw1rlwjpSpsuNQlWnQ6Xqpu6DZjfTgoGSoO4LbJ1wGaSaOWXKpe2cj2SJgW91kZnFoWh1nwn_IqW-4Am0_UqHC_TNPUTz1kig48V_FR2OUIMRW5E9K6_3-SUOWIuweXrCsaozYP-VmsmpF5EpHNzEXc8WFCyb3M8?purpose=inline)

**ISO/IEC/IEEE 12207:2026**

ソフトウェアライフサイクルプロセス。

要求定義から開発、運用、保守、廃棄までのソフトウェアプロセスを扱います。2026年4月に発行された新版です。

[image](https://www.google.com/s2/favicons?domain=https://www.iso.org\&sz=32)

Software life cycle processes+1



優先度：最高

[ISO/IEC/IEEE 15289:2019 - IEC-Normen - VDE VERLAG](https://images.openai.com/static-rsc-4/FpFQp0pPEw02KKgqUYsFghJU_-Ri5VeBE83awV9QPgMu8rPF5rvjPnZZW04LQW5uJSgBniAhL8pXNq7WcCijDOv3vhPnvaGQ4Z-RB0DGAF5O9-atJPURxlyrYofkhATvbhh0SMqhYJu4BFNqqTupZ7NQ5S_rhueT2kf6tPdXrMo?purpose=inline)

**ISO/IEC/IEEE 15289:2019**

ライフサイクル情報項目の内容。

要求仕様書や計画書などの成果物の目的・内容を整理するために利用します。

[image](https://www.google.com/s2/favicons?domain=https://www.iso.org\&sz=32)

ISO+1



優先度：最高

[ISO/IEC 25010:2023 - Product Quality Model for Systems and Software](https://images.openai.com/static-rsc-4/mLgNiJlvDGBg3cEpZX48vgGEY5lb5KoUuP-zbMoao0A93trU8KDi79jF7VRTkfD5UNhg5JfEt6V6mJzgZMTbGT8UIu6kW4dT38_jS-6oYbXSqlJ5WQBjCDtnDhgmyjeaXPMQu1qD6iV-v3rlMVct4vp3nYbtX4OO6O9Yx2NbkUo?purpose=inline)

**ISO/IEC 25010:2023**

ソフトウェア・ICT製品の品質モデル。

非機能要求・品質要求の体系化に活用します。2023版では9つの品質特性が定義されています。

[image](https://www.google.com/s2/favicons?domain=https://www.iso.org\&sz=32)

Product quality model+1



優先度：最高

[BS ISO/IEC/IEEE 42010:2022 Software, systems and enterprise. Architecture description](https://images.openai.com/static-rsc-4/_50uM3cgqyhm0fKbluAoOKqRvsoi4xo7-sSdhVoj89m1uJbQuoEJA2aLlv9Ooj5CSGvqQI51wk0fZ1QO7AZprkhpIOweKgdxpAV24okm9BAGxTtnD-RF5q6wEMfqrMytJUSd1RayvxQh12WFSn1BomAE6bhFVhF2ogYon7KDpBo?purpose=inline)

**ISO/IEC/IEEE 42010:2022**

アーキテクチャ記述。

要求からアーキテクチャへの展開、ステークホルダーの関心事、ビューやモデルの整理に利用します。

[image](https://www.google.com/s2/favicons?domain=https://www.iso.org\&sz=32)

Architecture description+1



優先度：高

[ISO/IEC/IEEE 29119-1:2022 - Software Testing General Concepts Standard](https://images.openai.com/static-rsc-4/lFWeUzmqXqfUEkBygIEsk27QIH2jov8zD-sXW0vmpCvHgzZjlAlpG8UXylq3LMbI7VmCvl_5Ds4zRCnO5RwEySVYzHAevmkbPRgIM-qLhE-k1oFMsENk0_XJmkKInZRhnCFAq_FaMmLs_ZOfWbcMzzBixv1yD82QNOF0I4A3hAI?purpose=inline)

**ISO/IEC/IEEE 29119-2:2021**

ソフトウェアテストプロセス。

要求からテスト計画・実施・結果までを管理する際に活用します。

[image](https://www.google.com/s2/favicons?domain=https://www.iso.org\&sz=32)

Part 2: Test processes+1



優先度：高

### **11.2 その他の関連規格**

| 規格                   | 主な役割          | 29148との関係       |
| -------------------- | ------------- | --------------- |
| ISO/IEC 25000シリーズ    | SQuaRE        | 品質要求・評価         |
| ISO/IEC 25030        | 品質要求          | 品質要求の仕様化        |
| ISO/IEC 25040        | 品質評価          | 品質評価プロセス        |
| ISO/IEC/IEEE 29119-4 | テスト技法         | 要求の検証方法         |
| ISO/IEC/IEEE 26514   | 利用者向け情報       | ユーザー要求・文書要求     |
| ISO/IEC/IEEE 42020   | アーキテクチャプロセス   | 要求からアーキテクチャへの展開 |
| ISO/IEC/IEEE 24765   | 用語集           | 要求工学用語の統一       |
| ISO/IEC/IEEE 15288   | システムライフサイクル   | システム要求のプロセス     |
| ISO/IEC/IEEE 12207   | ソフトウェアライフサイクル | ソフトウェア要求のプロセス   |

### **11.3 ISO規格以外の重要な資料**

#### **INCOSE Requirements Engineering関連資料**

INCOSE は、システムズエンジニアリングの実践的な知識体系を提供しています。

特に以下が有用です。

- INCOSE Systems Engineering Handbook
- INCOSE Guide for Writing Requirements
- INCOSE Requirements Working Groupの資料

要求の記述方法、要求の品質評価、レビューなどを具体的に学ぶために有用です。

#### **NASA Systems Engineering Handbook**

NASA Systems Engineering Handbook は、要求工学を実践するための参考資料として非常に有用です。

特に、要求の検証・妥当性確認・トレーサビリティのチェックリストが参考になります。

[image](https://www.google.com/s2/favicons?domain=https://science.nasa.gov\&sz=32)

NASA Science+1



#### **SEBoK**

SEBoK（Systems Engineering Body of Knowledge）は、システムズエンジニアリングに関する知識体系です。

システム要求定義、ステークホルダー要求、要求分析などの背景や実践を理解するために活用できます。

[image](https://www.google.com/s2/favicons?domain=https://sebokwiki.org\&sz=32)

SEBoK



## **12. 要求工学と他の開発活動の関係**

要求工学を独立した文書作成作業にしてしまうと、実際の開発に結び付きません。

重要なのは、要求を開発全体の情報基盤として扱うことです。

### **12.1 開発ライフサイクルとの関係**

## **Requirements Engineeringを中心とする開発体系**

**Requirements Engineering**

要求の抽出・分析・定義・検証・妥当性確認

**Business Analysis**

事業目的・業務・業務ルール

**Architecture**

構造・設計判断・技術制約

**Design & Implementation**

要求の実現

**Verification & Testing**

要求の充足確認

**Configuration Management**

バージョン・ベースライン

**Change Management**

要求変更・影響分析

各活動は要求情報を共有し、相互にフィードバックする。

### **12.2 アジャイル開発との関係**

29148はウォーターフォール専用の規格ではありません。

要求工学はアジャイル開発にも適用できます。

ただし、要求を最初にすべて確定させる方式ではなく、段階的に詳細化します。

| 要求情報                     | アジャイルでの扱い                    |
| ------------------------ | ---------------------------- |
| Business Needs           | プロダクトの目的として管理                |
| Stakeholder Requirements | 利用者・関係者のニーズとして管理             |
| System Requirements      | システム全体の能力・制約として管理            |
| Functional Requirements  | Epic・Feature・User Storyなどに展開 |
| Quality Requirements     | 品質要求・受入条件として管理               |
| Acceptance Criteria      | 各要求・ストーリーの受入基準               |
| Traceability             | 要求・バックログ・実装・テストを関連付ける        |
| Change Management        | バックログと変更管理を連携                |

注意点として、User Storyは要求そのものの代替ではありません。

例えば、

「利用者として、顧客を検索したい」

というUser Storyだけでは、検索条件、アクセス制御、性能、例外処理などの要求は明確になりません。

User Storyを要求の抽出・整理に利用し、その下に具体的な要求や受入条件を管理することを推奨します。

### **12.3 要求から設計への展開**

要求は設計を決定するものではなく、設計を制約・評価するための基盤です。

例えば、

```
REQ-SYS-001
顧客情報を検索できること
        |
        v
ARCH-001
検索機能のアーキテクチャ
        |
        v
DESIGN-001
顧客検索サービス
        |
        v
DESIGN-002
顧客検索API
        |
        v
IMPL-001
CustomerSearchService
        |
        v
TEST-001
顧客検索機能テスト
```

設計上の判断が必要な場合は、要求とアーキテクチャ判断を区別します。

例えば、検索方式をSQL Serverの全文検索にすることは、通常は要求ではなく設計・アーキテクチャ上の決定です。

ただし、組織や契約によって必須技術として指定されている場合は制約要求として管理します。

## **13. 品質要求を体系化する方法**

非機能要求の定義では、ISO/IEC 25010:2023を組み合わせることを強く推奨します。

### **13.1 品質モデル**

2023版の製品品質モデルは9つの品質特性を定義しています。

[image](https://www.google.com/s2/favicons?domain=https://www.iso.org\&sz=32)

Product quality model+1



| 品質特性                   | 主な内容   |
| ---------------------- | ------ |
| Functional suitability | 機能適合性  |
| Performance efficiency | 性能効率性  |
| Compatibility          | 互換性    |
| Interaction capability | 相互作用能力 |
| Reliability            | 信頼性    |
| Security               | セキュリティ |
| Maintainability        | 保守性    |
| Flexibility            | 柔軟性    |
| Safety                 | 安全性    |

この品質モデルを、品質要求を抽出するためのチェックリストとして活用します。

### **13.2 品質要求の定量化**

品質要求は、可能な限り測定可能な基準で定義します。

例えば、

| 品質特性            | 要求例                    |
| --------------- | ---------------------- |
| Performance     | 95パーセンタイル応答時間が2秒以内     |
| Reliability     | 定義した条件下でのエラー率が基準以下     |
| Security        | 指定された認証・認可条件を満たす       |
| Maintainability | 指定された保守作業を所定の条件で実施可能   |
| Compatibility   | 指定されたブラウザ・OSで動作する      |
| Usability       | 代表的な業務シナリオのタスク達成率が基準以上 |

数値を設定する際は、根拠、測定方法、対象範囲、評価環境をセットで管理してください。

### **13.3 品質要求の注意点**

「品質特性の一覧を作った」だけでは、品質要求を網羅したことにはなりません。

例えば、セキュリティ要求であれば、

- 認証
- 認可
- セッション管理
- 暗号化
- 監査ログ
- 脆弱性対応
- データ保護
- セキュリティ運用

など、対象システムに応じた具体的な分析が必要です。

品質モデルは要求の抽出を支援するものであり、すべてのプロジェクトにすべての品質特性を同じ水準で適用するものではありません。

## **14. AIを活用した要求工学**

要求工学は、AIを利用した開発プロセスとの相性が非常に良い領域です。

ただし、AIに要求の正当性や承認を全面的に任せることは推奨しません。

### **14.1 AIの活用領域**

| 活動       | AIの利用              |
| -------- | ------------------ |
| 要求抽出     | 文書・会話から候補を抽出       |
| 要求分析     | 重複・矛盾・不足の検出        |
| 要求分類     | 要求種別・階層の分類         |
| 要求仕様化    | 規約に沿った要求文の作成       |
| 品質評価     | 曖昧性・完全性などのチェック     |
| トレーサビリティ | 関連要求の候補抽出          |
| 影響分析     | 変更対象の候補抽出          |
| テスト設計    | 検証ケースの候補作成         |
| 文書生成     | StRS・SyRS・SRSなどの生成 |
| レビュー     | チェックリストに基づくレビュー    |

### **14.2 推奨するAI活用アーキテクチャ**

## **AI Requirements Engineering**

**Human Input**

業務知識・要求・制約・意思決定

**AI Requirements Agent**

抽出・分析・仕様化・品質評価

**Validation Engine**

Schema・ルール・整合性・トレーサビリティ検証

**Human Review & Approval**

人間による確認・承認

**Requirements Repository**

正式な要求情報・バージョン・証拠

**Design / Architecture**

**Test / Verification**

### **14.3 AI生成要求に必須とする情報**

AIが生成した要求には、以下の情報を残すことを推奨します。

- Source Evidence：根拠となる入力
- Derivation：導出過程
- Confidence：AIの確信度
- Review Status：レビュー状態
- Approval Status：承認状態
- Agent Version：AIエージェントのバージョン
- Prompt Version：プロンプトのバージョン
- Rule Version：適用ルールのバージョン
- Schema Version：データスキーマのバージョン

特に重要なのは、AIが推測した情報と、ステークホルダーが実際に合意した情報を区別することです。

AIが生成した要求を、承認済みの事実として扱ってはいけません。

### **14.4 AIによる自動品質チェック**

次のようなチェックを自動化すると効果的です。

```
Requirement Quality Check

1. Unique ID
2. Requirement Type
3. Requirement Level
4. Requirement Statement
5. Necessary
6. Appropriate
7. Unambiguous
8. Complete
9. Singular
10. Feasible
11. Verifiable
12. Correctness Evidence
13. Parent Traceability
14. Verification Method
15. Acceptance Criteria
16. Duplicate Detection
17. Conflict Detection
18. Terminology Consistency
```

ただし、CorrectnessやFeasibilityなどは、AIや静的ルールだけで完全に判定できるものではありません。

機械判定、人間による判断、実際の検証証拠を分けて管理してください。

## **15. 実務に導入するための推奨標準**

ここまでの内容を踏まえ、組織の開発標準として採用する場合の具体的な方針を示します。

### **15.1 推奨する要求管理体系**

私の推奨は、要求を単一のMarkdown文書で管理するのではなく、**構造化された要求情報をSingle Source of Truth（SSOT）として管理する方式**です。

特に、複数のプロジェクト、開発言語、システム、AIエージェントを横断する場合に有効です。

推奨構成：

```
requirements/
│
├── README.md
│
├── schemas/
│   ├── requirement.schema.json
│   ├── requirement-relation.schema.json
│   ├── stakeholder.schema.json
│   └── verification.schema.json
│
├── information-elements/
│   ├── overview.yaml
│   ├── requirements.yaml
│   ├── stakeholders.yaml
│   ├── constraints.yaml
│   ├── assumptions.yaml
│   └── risks.yaml
│
├── specifications/
│   ├── conops.md
│   ├── opscon.md
│   ├── stakeholder-requirements.md
│   ├── system-requirements.md
│   └── software-requirements.md
│
├── traceability/
│   ├── relationships.yaml
│   └── traceability-rules.yaml
│
├── verification/
│   ├── verification-methods.yaml
│   └── acceptance-criteria.yaml
│
├── management/
│   ├── requirements-management-plan.md
│   ├── change-management.md
│   └── baseline-policy.md
│
└── reports/
    ├── requirements-quality.md
    └── traceability-report.md
```

各ファイルの役割は次のとおりです。

| 管理対象     | 形式          | 役割       |
| -------- | ----------- | -------- |
| 要求情報     | YAML        | 正式な要求データ |
| 要求間の関係   | YAML        | トレーサビリティ |
| データ構造    | JSON Schema | 構造・型の検証  |
| 要求仕様書    | Markdown    | 人間が読む仕様  |
| 管理方針     | Markdown    | 運用ルール    |
| 分析結果     | Markdown    | 自動生成レポート |
| 検索・分析用DB | SQLite      | 派生インデックス |

SQLiteは派生データとし、YAMLから再構築できるようにします。

### **15.2 要求情報モデル**

要求の基本データモデルは、以下のように設計します。

```
requirement:
  id: REQ-SW-001

  name: Customer Search

  type: REQ-F

  level: SOFTWARE

  category: FUNCTIONAL

  statement: >
    The system shall allow authorized users
    to search customer records by customer ID.

  rationale: >
    Users need to locate customer information.

  source:
    type: STAKEHOLDER_REQUIREMENT
    id: REQ-STR-001

  priority: HIGH

  status: APPROVED

  verification:
    method: TEST
    acceptance_criteria:
      - Authorized users can search by customer ID.
      - Unauthorized users cannot access restricted records.

  attributes:
    confidence: HIGH
    criticality: MEDIUM

  ownership:
    owner: REQUIREMENTS_MANAGER

  version: 1.0.0
```

これは実装用の提案モデルであり、29148の公式YAMLスキーマではありません。

実際には、Requirement、Requirement Relationship、Verification、Evidence、Approvalなどを別の情報要素として正規化することを推奨します。

### **15.3 トレーサビリティのデータモデル**

要求を階層構造だけで管理するのではなく、関係を独立したデータとして管理します。

```
relationships:
  - source: REQ-STR-001
    target: REQ-SYS-001
    type: DERIVED_TO

  - source: REQ-SYS-001
    target: REQ-SW-001
    type: DERIVED_TO

  - source: REQ-SW-001
    target: DESIGN-001
    type: REALIZED_BY

  - source: REQ-SW-001
    target: TEST-001
    type: VERIFIED_BY
```

関係には、少なくとも次の属性を持たせることを推奨します。

- Relationship ID
- Source ID
- Target ID
- Relationship Type
- Rationale
- Evidence
- Status
- Created At
- Version

これにより、要求・設計・実装・テストを横断するトレーサビリティグラフを構築できます。

## **16. 要求工学の導入成熟度モデル**

最初から29148の考え方をすべて実装する必要はありません。

段階的に導入することを推奨します。

| レベル     | 段階       | 実施内容                    |
| ------- | -------- | ----------------------- |
| Level 1 | 基本管理     | 要求ID・分類・文章化             |
| Level 2 | 品質管理     | 要求品質チェック・レビュー           |
| Level 3 | トレーサビリティ | 上位要求・設計・テストの関連付け        |
| Level 4 | 統合管理     | 変更管理・ベースライン・影響分析        |
| Level 5 | 自動化      | Schema・自動検証・品質分析        |
| Level 6 | AI活用     | AIによる要求抽出・分析・仕様化・レビュー支援 |

これは29148が定める成熟度モデルではなく、組織への導入計画としての独自提案です。

### **16.1 最低限実装すべき管理機能**

私なら、次の機能を最初の導入範囲にします。

1. 要求IDの一意管理
2. 要求種別・階層の管理
3. 要求本文の管理
4. 要求の根拠・出典の管理
5. 要求品質チェック
6. 上位・下位要求の関連付け
7. 検証方法・受入基準の管理
8. 要求状態・承認状態の管理
9. 変更履歴の管理
10. トレーサビリティレポートの生成

これらが整ってから、設計・実装・テストとの統合やAIによる自動分析を拡張するのがよいと考えます。

## **17. 29148を適用するときの重要な注意点**

### **17.1 規格への適合と実務上の有効性を混同しない**

29148に書かれている考え方をそのまま採用すれば、良い開発ができるわけではありません。

組織の規模、システムの重要性、リスク、開発方法に応じて、適切な要求工学プロセスを選択する必要があります。

### **17.2 文書の作成が目的にならないようにする**

ConOps、StRS、SyRS、SRSを作成しても、それぞれの情報が矛盾していたり、更新されていなかったりすれば意味がありません。

文書の数より、情報の整合性・追跡可能性・更新可能性を重視してください。

### **17.3 要求と設計を区別する**

要求に実装方法を過剰に記述すると、設計の自由度を不必要に制限します。

要求では「何を満たすべきか」を定義し、設計では「どのように実現するか」を定義します。

ただし、技術的制約やインターフェース制約など、実現方法そのものが要求となる場合は例外です。

### **17.4 非機能要求を後回しにしない**

性能・セキュリティ・可用性・保守性などは、設計や実装の後半で追加すると、大規模な変更につながります。

初期段階から品質要求を抽出してください。

### **17.5 2026年の関連規格改訂を反映する**

ここは今回の調査で特に重要なポイントです。

29148:2018は、当時の12207:2017、15288:2015との調和を踏まえて作られています。

[image](https://www.google.com/s2/favicons?domain=https://www.iso.org\&sz=32)

ISO+1



しかし、2026年12月現在は、

| 規格                 | 現在の版            |
| ------------------ | --------------- |
| ISO/IEC/IEEE 29148 | 2018（第3版DIS作業中） |
| ISO/IEC/IEEE 12207 | 2026            |
| ISO/IEC/IEEE 15288 | 2023            |
| ISO/IEC/IEEE 15289 | 2019            |
| ISO/IEC 25010      | 2023            |
| ISO/IEC/IEEE 42010 | 2022            |

という状況です。

[image](https://www.google.com/s2/favicons?domain=https://www.iso.org\&sz=32)

Requirements engineering+5



したがって、29148:2018の内容をそのまま現在のライフサイクル規格体系に当てはめるのではなく、最新版との対応関係を確認する必要があります。

特に、次の3点を継続的に確認してください。

1. 29148:2018と12207:2026のプロセス対応。
2. 29148:2018と15288:2023のプロセス対応。
3. 次期29148が正式発行された場合の要求情報・プロセス・成果物の変更。

## **18. 最終的な推奨：どの規格をどう組み合わせるか**

実務で利用する場合、以下の役割分担が最も整理しやすいと考えます。

## **推奨する標準体系**

**ISO/IEC/IEEE 29148**

# **要求工学の中心規格**

要求の抽出・分析・仕様化・品質・管理

**ISO/IEC/IEEE 12207**

ソフトウェアライフサイクル

**ISO/IEC/IEEE 15288**

システムライフサイクル

**ISO/IEC/IEEE 15289**

成果物・情報項目

**ISO/IEC 25010**

品質モデル

**ISO/IEC/IEEE 42010**

アーキテクチャ記述

**ISO/IEC/IEEE 29119**

ソフトウェアテスト

**INCOSE / NASA / SEBoK**

実践方法・具体例・チェックリストの補完

私の推奨は、29148を要求工学の中心規格として採用し、12207・15288でライフサイクルを定義し、15289で成果物を整理し、25010で品質要求を体系化する構成です。

この組み合わせなら、要求定義だけで終わらず、設計・実装・テスト・運用まで一貫した開発標準を構築できます。

## **19. 参考資料・公式情報**

今回の調査で重要な一次情報・参考資料をまとめます。

### **A. ISO・IEC・IEEE公式資料**

| 資料                                                                                                                                                 | 内容                 |
| -------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------ |
| [ISO/IEC/IEEE 29148:2018](https://www.iso.org/standard/72089.html?utm_source=chatgpt.com)                                                          | 29148の公式規格情報       |
| [ISO/IEC/IEEE DIS 29148](https://www.iso.org/standard/94091.html?utm_source=chatgpt.com)                                                           | 次期29148の改訂状況       |
| [29148:2018 Online Browsing Platform](https://www.iso.org/obp/ui?_escaped_fragment_=iso:std:iso-iec-ieee:29148:ed-2:v1:en\&utm_source=chatgpt.com) | 規格の公開プレビュー         |
| [ISO/IEC/IEEE 12207:2026](https://www.iso.org/standard/90219.html?utm_source=chatgpt.com)                                                          | 最新のソフトウェアライフサイクル規格 |
| [ISO/IEC/IEEE 15288:2023](https://committee.iso.org/cms/live/live/en/sites/isoorg/contents/data/standard/08/17/81702.html?utm_source=chatgpt.com)  | システムライフサイクル規格      |
| [ISO/IEC/IEEE 15289:2019](https://www.iso.org/standard/74909.html?utm_source=chatgpt.com)                                                          | ライフサイクル情報項目        |
| [ISO/IEC 25010:2023](https://www.iso.org/standard/78176.html?utm_source=chatgpt.com)                                                               | 製品品質モデル            |
| [ISO/IEC/IEEE 42010:2022](https://www.iso.org/standard/74393.html?utm_source=chatgpt.com)                                                          | アーキテクチャ記述          |
| [ISO/IEC/IEEE 29119-2:2021](https://www.iso.org/standard/79428.html?utm_source=chatgpt.com)                                                        | テストプロセス            |

### **B. 実践的な参考資料**

| 資料                                                                                                                                                               | 内容                    |
| ---------------------------------------------------------------------------------------------------------------------------------------------------------------- | --------------------- |
| [NASA Systems Engineering Handbook](https://science.nasa.gov/wp-content/uploads/2023/04/nasa_systems_engineering_handbook_0.pdf?utm_source=chatgpt.com#page=209) | 要求品質・トレーサビリティのチェックリスト |
| [NASA Requirements Validation Guidance](https://nasa.gov/wp-content/uploads/2018/09/nasa_systems_engineering_handbook_0.pdf?utm_source=chatgpt.com#page=70)      | 要求の妥当性確認              |
| [SEBoK: System Requirements Definition](https://sebokwiki.org/wiki/System_Requirements_Definition?utm_source=chatgpt.com)                                        | システム要求定義              |
| [IEEE 29148-2018](https://standards.ieee.org/ieee/29148/6937/?utm_source=chatgpt.com)                                                                            | IEEEの規格説明             |

## **20. 保存するガイドラインのファイル名**

今回の内容を開発標準のリポジトリに保存するなら、以下を推奨します。

推奨ファイル名

`iso-iec-ieee-29148-requirements-engineering-guideline.md`

Markdown / English filename

&#x20;コピー

配置案：

```
docs/
└── references/
    └── requirements-engineering/
        ├── README.md
        ├── iso-iec-ieee-29148-requirements-engineering-guideline.md
        ├── iso-iec-ieee-29148-requirements-model.md
        ├── iso-iec-ieee-29148-requirements-quality-checklist.md
        ├── iso-iec-ieee-29148-traceability-guideline.md
        └── iso-iec-ieee-29148-implementation-guideline.md
```

なお、今回のガイドラインは基本方針をまとめたもので、実際の開発標準にする際には、要求データのJSON Schema、要求記述規約、レビュー基準、トレーサビリティ規則などを別途正式化することを推奨します。

**最も重要な結論**

ISO/IEC/IEEE 29148は、単にSRSを正しく書くための規格として扱うべきではありません。

要求を起点として、業務・ステークホルダー・システム・ソフトウェア・設計・実装・テストを一貫して結び付けるための、要求工学の基盤として採用することを推奨します。