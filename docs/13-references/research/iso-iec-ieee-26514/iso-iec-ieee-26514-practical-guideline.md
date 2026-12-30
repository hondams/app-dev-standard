# **ISO/IEC/IEEE 26514 実践ガイドライン**

**ソフトウェア利用者向け情報（Information for Users）の設計・開発・管理に関する包括的なガイドライン**として整理します。

ISO/IEC/IEEE 26514 は、ソフトウェアの利用者に提供する情報を、体系的に設計・開発するための国際規格です。

ここでいう利用者向け情報は、単なる操作マニュアルやヘルプだけではありません。

例えば、次のような成果物が対象になります。

- 利用者マニュアル（User Manual）
- インストール・セットアップガイド
- 操作手順書
- オンラインヘルプ
- チュートリアル
- リファレンスガイド
- トラブルシューティングガイド
- エラーメッセージや画面上の説明
- ソフトウェアに付随する利用者向け情報

重要なのは、ドキュメントを開発終了後に作る付属資料として扱うのではなく、**ソフトウェアの要求・設計・実装・テストと連携する開発対象として扱うこと**です。

今回のガイドラインでは、規格そのものの理解に加え、関連規格との関係、実務での適用方法、成果物、レビュー・検証、AIエージェントによる開発への適用まで整理します。

## **1. 規格の基本情報と位置付け**

**ISO/IEC/IEEE 26514:2022**

![Technical Documentation | Definition, Structure, Tips](images/f4ieAVOgyRF0n99CvXcvDgLE6ueriI5-rZey4zFMbLDjSPuD1RL0jhPLCWok2AoLOXon90o9zmfCEAwHjssI5bhD7FeyyN_-7PumeBTHpv20h0546Gx-klJ5p0B_39YI7AgpUMzX6r_PRUIpoEEq6UUDH.jpg)

*Systems and software engineering — Design and development of information for users*

- 発行：2022年1月
- 版：第1版
- 発行主体：ISO / IEC / IEEE
- 技術委員会：ISO/IEC JTC 1/SC 7
- 分野：35.080 Software
- ページ数：64ページ

  発行済み国際規格

出典：[ISO公式規格ページ](https://www.iso.org/standard/77451.html?utm_source=chatgpt.com)&#x20;

[image](https://www.google.com/s2/favicons?domain=https://www.iso.org\&sz=32)

ISO+1



### **1.1 規格の目的**

この規格の目的は、ソフトウェアの利用者が、ソフトウェアを安全かつ効果的・効率的に利用するために必要な情報を、体系的に設計・開発することです。

具体的には、以下の3つを規定しています。

| 領域        | 内容                           |
| --------- | ---------------------------- |
| 開発プロセス    | 利用者が必要とする情報を特定し、設計・開発・提供する方法 |
| 情報アーキテクチャ | 情報の分類、構造、関連付け、ナビゲーション        |
| 情報成果物     | 情報の構成、内容、形式、品質に関する要求事項       |

特に重要なのは、プロセス規格と成果物規格の両方の性質を持つことです。

つまり、「どのように利用者向け情報を作るか」と「作成された情報がどのような構造・内容・形式であるべきか」を一体的に扱います。

[image](https://www.google.com/s2/favicons?domain=https://www.iso.org\&sz=32)

ISO+1



### **1.2 2008年版から2022年版への変更**

| 項目       | ISO/IEC 26514:2008 | ISO/IEC/IEEE 26514:2022           |
| -------- | ------------------ | --------------------------------- |
| 規格の位置付け  | 利用者文書の設計・開発        | 利用者向け情報の設計・開発                     |
| 情報開発     | 文書中心の考え方が強い        | 情報設計・開発を重視                        |
| 上位の関連規格  | 旧体系                | IEC/IEEE 82079-1:2019を規範参照        |
| API      | 現行版の追加項目           | API向け情報を明示                        |
| チャットボット  | 現行版の追加項目           | チャットボット向け情報を明示                    |
| コンテンツ再利用 | 文書単位の考え方が中心        | Single Source Documentationにも適用可能 |

2022年版は2008年版を技術的に改訂した第1版です。

特に注目すべき変更は次の3点です。

1. 利用者向け情報の設計・開発への重点移動。
2. IEC/IEEE 82079-1の規範参照。
3. APIおよびチャットボットに関する規定の追加。

[image](https://www.google.com/s2/favicons?domain=https://www.iso.org\&sz=32)

ISO+1

**実務上の判断：** 新規に社内標準を策定する場合は、2008年版ではなく2022年版を基準にすることを推奨します。

## **2. ISO/IEC/IEEE 26514の適用範囲**

### **2.1 対象となる利用者向け情報**

26514は、特定の文書形式を前提とした規格ではありません。

以下のような情報を対象にできます。

**① マニュアル・ガイド**

![Unlocking Brand Stories with Printed Booklets & Catalogues - Wee Print Ltd](images/qwygELZ0aAzhmGzoVRQ_yXkg51EqSo56iDk7cWHuL3vTJGlfNFhgkdgKUfVM_rlq47GikZEYbo6x5DLOECytnPy8Y58vL0MJj-cD8W40n8UZ0hiS7mhxcMLZy5eiCSdChWSiUPA17UvyFdPDTXlnHEJxE.jpg)

- User Manual
- User Guide
- Getting Started Guide
- Installation Guide
- Administrator Guide
- Operation Guide

**② オンラインヘルプ**

![Modern Help Desk Solution (Customer Service Software) - HelpSpace](images/-JLn3ayBAOQF30rVyp12PKmSD6GcHIU2wps_1kEszvQ1caS44SWPKDI29Mf87v-is-xKWdEX1gmQumIAYHfX5x475zk0E2o6WrsCuHWfUi1E9DWt0zxlWpxwv7xKwssgAOxBSTG4NSJ6-exIX_3F7HCXF.jpg)

- Online Help
- Context-sensitive Help
- FAQ
- Knowledge Base
- Troubleshooting Guide
- Embedded Help

**③ API・開発者向け情報**

![API Explorer change? - Developers & API - Asana Forum](images/puY9mBskn2LBkfUD5eKe_EVKxKRGdOmJppafafq_b6OmomhReazntPDh0x2fcMBfj7VgSLzVUueCCb4YikZZyIdR4gp2Lz2xYe10zbxG8lfapUvpLoKe7YPlr4sgUqBHL31zGGPOG-dq9eNvkFv5lZ2Fs.jpg)

- API Reference
- API Developer Guide
- SDK Documentation
- CLI Reference
- Configuration Reference

**④ マルチメディア情報**

![SWYFT Solutions - Pinnacle Series](images/zeoqB0UkX9V0Xla-SN4gxiUExqwXTWwfytjrYUmnkF7HeLKYOZicEDekpzNme8F6VKg_9g4SZSwgLM-DSq3Brqo9MiGwmgN7mmjbsv9nUvYgxKGw_bR0JmDYSGAXok_eq7KE2jHTeDKT-L-faonAJn1TO.jpg)

- チュートリアル
- 操作動画
- アニメーション
- 音声による説明
- インタラクティブな操作ガイド

これらは規格の適用可能な情報の例です。個別の情報媒体について、すべての技術的側面を26514だけで規定しているわけではありません。

[image](https://www.google.com/s2/favicons?domain=https://www.iso.org\&sz=32)

ISO+1



### **2.2 対象外または別規格との組み合わせが必要なもの**

次の情報については、26514を単独で適用するのではなく、目的に応じて別の規格を組み合わせる必要があります。

| 情報               | 推奨する扱い               |
| ---------------- | -------------------- |
| ソフトウェア要求仕様書      | ISO/IEC/IEEE 29148   |
| ソフトウェアアーキテクチャ設計書 | ISO/IEC/IEEE 42010   |
| ソフトウェア詳細設計書      | ISO/IEC/IEEE 12207など |
| 内部保守・開発者向け設計資料   | 26514の主対象とは区別        |
| 製品全般の使用説明        | IEC/IEEE 82079-1     |
| 正式な研修教材          | 教育・訓練関連の規格と併用        |
| アクセシビリティ         | WCAGなどと併用            |

ここで重要なのは、**利用者向け情報と開発者向け技術文書を明確に区別すること**です。

例えば、以下は別の情報成果物として管理するべきです。

- 利用者向け：アプリケーション操作マニュアル
- 管理者向け：システム管理ガイド
- 開発者向け：APIリファレンス
- 開発・保守担当者向け：アーキテクチャ設計書
- 運用担当者向け：運用手順書

ただし、APIリファレンスや管理者ガイドなどは、想定する読者と目的によって26514の適用対象になり得ます。

## **3. 26514の構成と重要な要求事項**

規格の構成を理解することは、実務で利用するうえで重要です。

公開されている規格情報とプレビューから確認できる構成は、次のように整理できます。

| 章 | 領域                                       | 主な内容         |
| - | ---------------------------------------- | ------------ |
| 1 | Scope                                    | 適用範囲         |
| 2 | Normative references                     | 規範参照         |
| 3 | Terms and definitions                    | 用語・定義        |
| 4 | General                                  | 一般事項         |
| 5 | Information management process           | 情報管理プロセス     |
| 6 | Information architecture and development | 情報アーキテクチャと開発 |
| 7 | Quality characteristics                  | 情報の品質特性      |
| 8 | Information content and structure        | 情報の内容と構造     |
| 9 | Information format                       | 情報の形式        |

※章名・構成の確認には規格の公開プレビューを使用しています。正式な適合性評価では、規格原文を確認してください。

[image](https://www.google.com/s2/favicons?domain=https://standards.iteh.ai\&sz=32)

Design and Development of User Information+1



### **3.1 第5章：Information Management Process**

情報開発プロジェクトをどのように計画・管理するかに関する領域です。

主な管理事項は以下です。

- 情報開発プロジェクトの計画
- 情報開発プロジェクトの管理
- 開発体制・役割
- 開発スケジュール
- 情報成果物の管理
- ソフトウェア開発との連携

重要なのは、ソフトウェア開発と情報開発を独立した活動にしないことです。

例えば、ソフトウェアに機能を追加する場合、次の作業も開発計画に含めます。

1. 新機能の利用者向け情報の必要性を確認する。
2. 対象利用者と必要な情報を特定する。
3. マニュアル・ヘルプの変更を計画する。
4. ソフトウェアの変更と並行して情報を作成する。
5. ソフトウェアと利用者向け情報を一緒に検証する。
6. リリース対象として一緒に管理する。

### **3.2 第6章：Information Architecture and Development**

26514の中心的な領域です。

利用者向け情報をどのように設計・開発するかを扱います。

#### **6.1 プロジェクト要求・目的・制約**

確認する項目：

- ソフトウェアの目的
- ソフトウェアの要求・目標
- 利用者向け情報の要求
- 情報の形式・スタイルに関する組織標準
- 情報の保護・セキュリティ
- ユーザビリティ目標
- 利用可能な開発ツール
- スケジュール制約
- 将来のバージョンアップや変更計画

特に、情報に関する要求の出所を記録し、要求の妥当性を追跡できるようにすることが重要です。

[image](https://www.google.com/s2/favicons?domain=https://previewnorm.com\&sz=32)

previewnorm.com+1



#### **6.2 Audience and Task Analysis**

最重要領域

利用者分析とタスク分析です。

**A. Audience Analysis（利用者分析）**

利用者を単純に「一般利用者」と一括りにしてはいけません。

例えば、業務システムであれば次のように分類します。

| 利用者     | 特徴          | 必要な情報           |
| ------- | ----------- | --------------- |
| 一般利用者   | 日常的な業務操作    | 基本操作・業務手順       |
| 管理者     | ユーザー・設定管理   | 管理操作・設定         |
| システム管理者 | システム全体の管理   | 環境構築・監視・障害対応    |
| 開発者     | APIや連携機能の利用 | API仕様・サンプル      |
| サポート担当者 | 問い合わせ対応     | FAQ・トラブルシューティング |

分析する特性：

- 背景知識
- 経験・教育水準
- 使用言語
- 利用目的
- 利用頻度
- 学習段階
- 作業環境
- 必要な支援のレベル

**B. Task Analysis（タスク分析）**

利用者が実行する業務や操作を分析します。

例えば、注文管理システムなら次のようになります。

**業務タスク：注文を登録する**

1. 注文管理画面を開く
2. 新規登録を選択する
3. 顧客情報を入力する
4. 注文商品を登録する
5. 入力内容を確認する
6. 登録を実行する
7. 登録結果を確認する

**併せて分析する事項**

- 前提条件
- 必要な権限
- 入力データ
- 処理結果
- エラー条件
- 例外処理
- 取り消し・再実行

この分析結果から、利用者向け情報の必要性と内容を導きます。

例えば、単に画面のボタンの説明をするのではなく、注文登録という利用者の目的を達成できる情報を設計します。

規格では利用者の経験、言語、作業環境、利用方法、利用頻度なども分析対象としています。

[image](https://www.google.com/s2/favicons?domain=https://previewnorm.com\&sz=32)

previewnorm.com+1



#### **6.3 Development（開発）**

主な活動：

- 情報収集
- 情報の整理
- 情報の作成
- 情報の構造化
- 情報間の関連付け

情報の根拠として、次の情報源を活用します。

- 要求仕様
- ユースケース
- 業務フロー
- 画面設計
- API仕様
- データ定義
- 実装内容
- テスト仕様
- 実際の操作結果

**実務上の推奨：** 仕様書だけを情報作成の根拠にせず、実際のソフトウェア動作と照合してください。

#### **6.4 Review（レビュー）**

作成された情報をレビューします。

レビュー対象：

- 正確性
- 完全性
- 分かりやすさ
- 一貫性
- 利用者への適合性
- ソフトウェアとの整合性
- 表記・用語の統一

#### **6.5 Prototypes and Drafts**

完成版をいきなり作るのではなく、プロトタイプやドラフトを用いて、構成や表現を早い段階で確認します。

特にオンラインヘルプ、チュートリアル、画面連動型の情報では有効です。

#### **6.6 Content Management During Development**

開発中の情報コンテンツを適切に管理します。

例えば、次のような管理が必要です。

- コンテンツの識別
- バージョン管理
- 再利用
- 変更履歴
- レビュー状態
- 承認状態

#### **6.7 Translation Considerations**

翻訳・ローカライズを考慮した設計です。

- 翻訳しやすい文章
- 用語の統一
- 言語依存表現の管理
- 画面・画像内の文字列への配慮
- 複数言語でのレイアウト
- 翻訳対象の識別

#### **6.8 Final Assembly and Review**

各情報を統合し、全体としての一貫性と完全性を確認します。

#### **6.9 Packaging**

情報成果物を適切な形式でパッケージ化します。

#### **6.10 Release**

利用者に提供するリリース作業です。

#### **6.11 Updating and Maintenance**

ソフトウェアの変更に合わせて利用者向け情報を更新します。

#### **6.12 Version Control and Change Control**

情報のバージョンと変更を管理します。

これらの活動は、規格の公開目次で確認できる開発ライフサイクルの主要構成です。

[image](https://www.google.com/s2/favicons?domain=https://standards.iteh.ai\&sz=32)

Design and Development of User Information+1



## **4. 利用者向け情報の品質特性**

26514では、情報そのものの品質も重要な対象になります。

実務では、次の品質特性を評価基準として使うことを推奨します。

| 品質特性  | 意味            | 確認ポイント              |
| ----- | ------------- | ------------------- |
| 正確性   | 情報が正しい        | 実際の動作・仕様と一致する       |
| 完全性   | 必要な情報が揃っている   | 重要なタスクや例外が欠落していない   |
| 一貫性   | 表現・構造が統一されている | 用語、見出し、操作表現が統一されている |
| 明瞭性   | 内容を理解できる      | 曖昧な表現がない            |
| 簡潔性   | 不要な情報が少ない     | 重複や冗長な説明がない         |
| アクセス性 | 必要な情報を発見できる   | 検索・目次・リンクが機能する      |
| 利用適合性 | 利用者に合っている     | 対象者の知識や経験に適合する      |
| 保守性   | 更新しやすい        | 変更箇所を特定・更新できる       |

※上表は実務用に整理した評価体系です。26514の正式な品質特性・要求事項と一対一に対応する公式分類表ではありません。

### **4.1 特に重要な品質評価**

例えば、以下のような問題を検出する必要があります。

**正確性の問題**

- 存在しないボタンを説明している。
- 古い画面のスクリーンショットが掲載されている。
- APIのパラメータが実装と一致しない。

**完全性の問題**

- エラー発生時の対応が書かれていない。
- 操作の前提条件が説明されていない。
- 権限不足の場合の動作が説明されていない。

**利用適合性の問題**

- 初心者向けなのに専門用語が多い。
- 管理者向けなのに一般利用者向けの説明しかない。
- 業務の目的ではなく、画面の機能だけを説明している。

**保守性の問題**

- 同じ操作説明が複数の文書に重複している。
- バージョンとの対応関係が分からない。
- 変更された機能に関連する文書を特定できない。

## **5. 第8章：情報の内容と構造**

ここは26514を実務で使う際に特に重要な部分です。

26514では、利用者向け情報を機能別に構成する考え方が示されています。

基本となる情報タイプは次の4種類です。

01

**Conceptual Information**

## **概念情報**

利用者が機能や業務を理解するための情報。

例：

- システムの概要
- 機能の目的
- 業務上の概念
- 用語の意味
- 機能間の関係

  「これは何か」「なぜ必要なのか」

02

**Instructional Information**

## **操作・手順情報**

利用者が目的を達成するための手順。

例：

- 初期設定
- データ登録
- データ更新
- 承認操作
- 業務処理

  「どのように実行するのか」

03

**Reference Information**

## **リファレンス情報**

必要な情報を素早く参照するための資料。

例：

- 項目定義
- パラメータ
- コマンド一覧
- エラーコード
- 設定値
- API仕様

  「この項目・機能の詳細は何か」

04

**Troubleshooting Information**

## **トラブルシューティング情報**

問題の原因を特定し、解決するための情報。

例：

- エラー発生時の対応
- 障害原因
- 解決方法
- 復旧手順
- 問い合わせ方法

  「問題が発生したとき、どうすればよいか」

この4種類を基礎に情報体系を設計することが重要です。

[image](https://www.google.com/s2/favicons?domain=https://previewnorm.com\&sz=32)

previewnorm.com+2



### **5.1 推奨する情報構造**

例えば、業務アプリケーションの利用者向け情報を次のように構成できます。

```
user-documentation/
│
├── 01-overview/
│   ├── introduction.md
│   ├── system-overview.md
│   ├── concepts.md
│   └── glossary.md
│
├── 02-getting-started/
│   ├── prerequisites.md
│   ├── installation.md
│   └── initial-setup.md
│
├── 03-tasks/
│   ├── customer-management/
│   │   ├── customer-register.md
│   │   ├── customer-update.md
│   │   └── customer-search.md
│   │
│   └── order-management/
│       ├── order-register.md
│       ├── order-update.md
│       └── order-cancel.md
│
├── 04-reference/
│   ├── screens/
│   ├── fields/
│   ├── settings/
│   ├── error-codes/
│   └── api/
│
├── 05-troubleshooting/
│   ├── common-problems.md
│   ├── error-handling.md
│   └── recovery.md
│
└── 06-administration/
    ├── user-management.md
    ├── system-settings.md
    └── maintenance.md
```

これは規格が指定する唯一のフォルダ構造ではなく、4種類の情報を実務で管理するための推奨例です。

### **5.2 トピック単位の情報設計**

情報を巨大な1冊のマニュアルにまとめるのではなく、意味のある小さな情報単位に分割することを推奨します。

例えば、操作手順のトピックであれば次のように構成します。

```
# 顧客情報を登録する

## 目的
新しい顧客情報をシステムに登録します。

## 前提条件
- 顧客管理権限があること
- システムにログインしていること

## 操作手順

1. 顧客管理画面を開きます。
2. 新規登録を選択します。
3. 必要な項目を入力します。
4. 登録内容を確認します。
5. 登録を実行します。

## 入力項目
各項目の詳細は、顧客情報リファレンスを参照してください。

## 結果
顧客情報が登録されます。

## エラー・例外
入力内容に問題がある場合は、エラーメッセージが表示されます。

## 関連情報
- 顧客情報を更新する
- 顧客情報を検索する
- 顧客情報の項目定義
```

このように、情報の種類に応じて構造を標準化すると、再利用・レビュー・更新が容易になります。

## **6. 第9章：情報の形式と提示方法**

同じ内容でも、提示方法によって利用者の理解度や操作効率は変わります。

26514は印刷物と電子媒体の両方を対象にし、媒体に依存しない要求を基本としています。

[image](https://www.google.com/s2/favicons?domain=https://www.iso.org\&sz=32)

ISO+1



### **6.1 媒体の選択**

| 媒体       | 適した情報         |
| -------- | ------------- |
| PDF      | 正式なマニュアル・配布資料 |
| HTML     | オンラインマニュアル    |
| Web Help | 操作中のヘルプ       |
| Markdown | 開発・管理用の原稿     |
| 動画       | 複雑な操作の説明      |
| 音声       | 音声による案内       |
| アプリ内ヘルプ  | 操作中に必要な情報     |
| チャットボット  | 質問応答・情報検索     |

### **6.2 電子的な情報提供で考慮する事項**

- 情報の検索性
- 目次とナビゲーション
- 関連トピックへのリンク
- 画面サイズへの対応
- モバイル環境
- アクセシビリティ
- 検索エンジンへの対応
- 情報の更新と配信
- バージョンの識別

### **6.3 スタイルガイド**

組織として利用者向け情報の品質を統一するため、スタイルガイドを作成します。

推奨する管理項目：

| 分類   | 管理項目           |
| ---- | -------------- |
| 言語   | 文体、敬体・常体、文章の長さ |
| 用語   | 用語集、略語、表記ルール   |
| 見出し  | 階層、命名規則        |
| 操作説明 | 手順の書き方         |
| 注意事項 | 警告・注意・補足の表記    |
| 画面   | スクリーンショットの扱い   |
| 図表   | 図、表、フローチャート    |
| リンク  | 関連情報の参照方法      |
| コード  | コマンド・コード例の書式   |
| 多言語  | 翻訳・ローカライズの規則   |

スタイルガイドは、単なる文章作法ではなく、情報成果物全体の一貫性を維持するための設計基準として扱うべきです。

## **7. API・チャットボットへの適用**

2022年版で追加された重要なテーマです。

### **7.1 API Documentation**

API向け情報には、大きく分けて次の2種類があります。

| 種類              | 目的              |
| --------------- | --------------- |
| API Reference   | APIの各要素の詳細を参照する |
| Developer Guide | APIを利用する方法を理解する |

例えば、API Referenceには次の情報を含めます。

- APIエンドポイント
- HTTPメソッド
- パラメータ
- リクエスト形式
- レスポンス形式
- データ型
- 必須・任意
- エラーコード
- 認証・認可
- 制約事項

Developer Guideには次の情報を含めます。

- 利用開始方法
- 認証設定
- 接続方法
- 基本的な利用例
- 業務シナリオ
- エラー処理
- 再試行
- ページング
- レート制限

**推奨：** API仕様の構造化データをSingle Source of Truthとし、OpenAPIなどからAPI Referenceを生成する方式を採用します。

### **7.2 Chatbot Documentation**

チャットボットに関しては、利用者が正しく利用できるように、次の情報を設計します。

- チャットボットの目的
- 対応可能な質問
- 対応できない質問
- 質問の入力方法
- 回答の見方
- 会話の終了方法
- 人間の担当者への引き継ぎ
- 個人情報・機密情報の扱い
- 回答の信頼性・限界

特に、AIチャットボットでは次の点が重要です。

1. 回答できる範囲を明示する。
2. 回答の根拠や出典を確認できるようにする。
3. 不確実な回答を確定情報のように表示しない。
4. 人間へのエスカレーション手段を提供する。
5. 利用者の入力データの取り扱いを説明する。

なお、これらは26514のチャットボット関連規定を実務に展開するための推奨事項であり、上記すべてが規格の逐語的な要求事項という意味ではありません。

## **8. 関連するISO/IEC/IEEE規格の体系**

26514を十分に使いこなすには、2651xシリーズ全体を理解することが重要です。

### **8.1 2651xシリーズ**

**利用者向け情報のライフサイクル**

**26511 — Management**

情報開発の戦略・計画・管理

**26512 — Acquisition / Supply**

情報成果物の調達・供給

**26513 — Testing / Review**

情報成果物のテスト・レビュー

中心となる規格

**26514 — Design / Development**

情報の設計・開発・構造・内容・形式

**26515 — Agile**

アジャイル開発での情報開発

**26516 — Videos**

操作動画の開発・制作

**26531 — Content Management**

コンテンツの管理・再利用・公開

各規格の役割を整理すると次のとおりです。

| 規格                 | 主な役割     | 2026年12月時点の状況   |
| ------------------ | -------- | --------------- |
| ISO/IEC/IEEE 26511 | 情報開発管理   | 2018年版。第3版CD策定中 |
| ISO/IEC/IEEE 26512 | 調達・供給    | 2026年版          |
| ISO/IEC/IEEE 26513 | テスト・レビュー | 2026年版          |
| ISO/IEC/IEEE 26514 | 設計・開発    | 2022年版          |
| ISO/IEC/IEEE 26515 | アジャイル開発  | 2018年版          |
| ISO/IEC/IEEE 26516 | 操作動画の制作  | 2026年版          |
| ISO/IEC/IEEE 26531 | コンテンツ管理  | 2023年版          |

特に、2026年には26512と26513の新版が発行されています。古い解説資料では2017年版・2018年版の情報が残っている可能性があるため注意が必要です。

また、26511は第3版の委員会ドラフトが審議中であり、まだ正式発行版ではありません。

### **8.2 関連する主要規格**

2651x以外にも、次の規格との組み合わせが有効です。

| 規格                    | 名称・領域         | 26514との関係         |
| --------------------- | ------------- | ----------------- |
| ISO/IEC/IEEE 12207    | ソフトウェアライフサイクル | 情報開発をソフトウェア開発に統合  |
| ISO/IEC/IEEE 15288    | システムライフサイクル   | システム全体の情報管理       |
| IEC/IEEE 82079-1:2019 | 使用情報の作成       | 利用者向け情報の一般原則      |
| ISO/IEC/IEEE 29148    | 要求工学          | 利用者の情報要求の整理       |
| ISO/IEC/IEEE 42010    | アーキテクチャ記述     | 技術情報の構造・記述        |
| ISO 9241-210          | 人間中心設計        | 利用者・タスク分析との連携     |
| ISO/IEC 25010         | 製品品質モデル       | ユーザビリティなどの品質との連携  |
| ISO/IEC 25022         | 利用時品質の測定      | 情報利用の成果測定との連携     |
| WCAG 2.2              | Webアクセシビリティ   | 電子的な情報提供のアクセシビリティ |

特に重要なのは、次の4つです。

**① IEC/IEEE 82079-1:2019**

製品の使用情報全般について、設計・作成の原則と要求事項を定めます。26514がソフトウェア利用者向け情報に焦点を当てるのに対し、82079-1は製品一般を対象にします。26514の規範参照でもあります。

[image](https://www.google.com/s2/favicons?domain=https://webstore.iec.ch\&sz=32)

IEC+1



**② ISO/IEC/IEEE 12207**

ソフトウェアライフサイクルの中に情報開発を組み込みます。26514は情報開発者の視点から具体化する規格として位置付けられています。

[image](https://www.google.com/s2/favicons?domain=https://www.iso.org\&sz=32)

ISO+1



**③ ISO 9241-210**

利用者の実際の状況・要求・タスクを理解し、人間中心設計を進めるための規格です。26514のAudience AnalysisやTask Analysisとの親和性が高いです。

[image](https://www.google.com/s2/favicons?domain=https://www.iso.org\&sz=32)

ISO+1



**④ ISO/IEC/IEEE 26531:2023**

情報を小さなコンテンツ単位で管理し、再利用し、複数形式に出力するための規格です。26514の設計・開発を組織的に拡張するうえで重要です。

[image](https://www.google.com/s2/favicons?domain=https://www.iso.org\&sz=32)

ISO+1



## **9. 実務での適用方法：推奨開発プロセス**

ここからは、規格を実際のソフトウェア開発プロジェクトで使うための方法です。

26514を単にマニュアル作成チェックリストとして使うのではなく、情報開発のライフサイクルとして適用することを推奨します。

### **9.1 全体プロセス**

## **Information Development Lifecycle**

1. **Information Planning**

   情報開発の目的・対象範囲・成果物・計画を定義
2. **Audience Analysis**

   利用者の分類・特性・知識・利用環境を分析
3. **Task Analysis**

   利用者の業務・操作・目的・例外を分析
4. **Information Architecture**

   情報の分類・構造・ナビゲーション・関係を設計
5. **Information Development**

   概念・操作・リファレンス・トラブル対応情報を作成
6. **Review and Validation**

   内容・正確性・完全性・利用性を検証
7. **Assembly and Packaging**

   情報を統合し、提供形式に変換
8. **Release and Publication**

   利用者に提供し、対象バージョンを管理
9. **Maintenance**

   ソフトウェアの変更に合わせて情報を更新

これは実務で使うための推奨プロセスモデルです。規格の章順をそのまま作業順序として強制するものではありません。

### **9.2 各工程の入力・作業・出力**

| 工程    | 主な入力          | 主な成果物                        |
| ----- | ------------- | ---------------------------- |
| 計画    | 製品要求、プロジェクト計画 | Information Development Plan |
| 利用者分析 | ペルソナ、利用者要求    | Audience Specification       |
| タスク分析 | ユースケース、業務フロー  | Task Analysis                |
| 情報設計  | タスク分析、製品構造    | Information Architecture     |
| 情報開発  | 設計・仕様・実装      | Documentation Topics         |
| レビュー  | ドラフト、要求事項     | Review Records               |
| 検証    | 完成候補版、テストケース  | Validation Report            |
| 公開    | 承認済み情報        | Published Documentation      |
| 保守    | 変更要求、リリース情報   | Documentation Change Records |

### **9.3 工程ごとの実施ガイドライン**

**工程1：Information Planning**

最初に次の事項を決めます。

- なぜ情報を作成するのか
- 誰が利用するのか
- 何を説明するのか
- どの媒体で提供するのか
- どの言語に対応するのか
- どのバージョンを対象とするのか
- どのような品質を達成するのか

成果物：`information-development-plan.md`

**工程2：Audience Analysis**

利用者を分類し、各利用者の知識や利用目的を整理します。

成果物：`audience-specification.md`

**工程3：Task Analysis**

利用者が実際に行うタスクを分析します。

成果物：`task-analysis.md`

**工程4：Information Architecture**

情報の分類、構造、ナビゲーション、関連情報を設計します。

成果物：`information-architecture.md`

**工程5：Information Development**

情報タイプ別のテンプレートに従ってコンテンツを作成します。

成果物：各種Markdown、API Reference、Help Topicsなど。

**工程6：Review and Validation**

内容レビューと利用者による検証を行います。

成果物：`documentation-review-report.md`、`documentation-validation-report.md`

**工程7：Assembly and Packaging**

複数のコンテンツを統合し、HTML・PDFなどを生成します。

成果物：公開候補版。

**工程8：Release**

対象製品バージョンと対応する利用者向け情報を公開します。

成果物：`documentation-release-record.md`

**工程9：Maintenance**

製品の変更に対応して情報を更新します。

成果物：`documentation-change-record.md`

## **10. 成果物体系の設計**

26514を組織標準として導入する場合、成果物を明確に定義する必要があります。

以下は推奨する成果物体系です。

### **10.1 管理・計画系**

| ID          | 成果物                            | 内容        |
| ----------- | ------------------------------ | --------- |
| DOC-MGT-001 | Information Development Policy | 情報開発の組織方針 |
| DOC-MGT-002 | Information Development Plan   | 情報開発計画    |
| DOC-MGT-003 | Documentation Scope            | 対象範囲      |
| DOC-MGT-004 | Documentation Schedule         | 開発スケジュール  |
| DOC-MGT-005 | Roles and Responsibilities     | 役割・責任     |
| DOC-MGT-006 | Documentation Quality Plan     | 品質計画      |

### **10.2 分析・設計系**

| ID          | 成果物                       | 内容        |
| ----------- | ------------------------- | --------- |
| DOC-ARC-001 | Audience Specification    | 利用者分類     |
| DOC-ARC-002 | Persona Specification     | 利用者像      |
| DOC-ARC-003 | Task Analysis             | タスク分析     |
| DOC-ARC-004 | Information Requirements  | 情報要求      |
| DOC-ARC-005 | Information Architecture  | 情報構造      |
| DOC-ARC-006 | Navigation Design         | ナビゲーション設計 |
| DOC-ARC-007 | Information Model         | 情報モデル     |
| DOC-ARC-008 | Documentation Style Guide | 表記・文章標準   |

### **10.3 コンテンツ系**

| ID          | 成果物                   | 内容       |
| ----------- | --------------------- | -------- |
| DOC-CNT-001 | User Guide            | 利用者ガイド   |
| DOC-CNT-002 | Getting Started Guide | 初期利用ガイド  |
| DOC-CNT-003 | Operation Guide       | 操作ガイド    |
| DOC-CNT-004 | Administration Guide  | 管理者ガイド   |
| DOC-CNT-005 | Reference Guide       | リファレンス   |
| DOC-CNT-006 | Troubleshooting Guide | トラブル対応   |
| DOC-CNT-007 | API Reference         | API仕様    |
| DOC-CNT-008 | FAQ                   | よくある質問   |
| DOC-CNT-009 | Online Help           | オンラインヘルプ |
| DOC-CNT-010 | Glossary              | 用語集      |

### **10.4 品質・検証系**

| ID         | 成果物                              | 内容          |
| ---------- | -------------------------------- | ----------- |
| DOC-QA-001 | Documentation Review Checklist   | レビューチェックリスト |
| DOC-QA-002 | Documentation Review Report      | レビュー結果      |
| DOC-QA-003 | Documentation Test Specification | 検証仕様        |
| DOC-QA-004 | Documentation Validation Report  | 検証結果        |
| DOC-QA-005 | Documentation Defect List        | 不具合一覧       |
| DOC-QA-006 | Documentation Quality Metrics    | 品質測定結果      |

### **10.5 リリース・保守系**

| ID          | 成果物                            | 内容       |
| ----------- | ------------------------------ | -------- |
| DOC-REL-001 | Documentation Release Plan     | 公開計画     |
| DOC-REL-002 | Documentation Release Record   | 公開記録     |
| DOC-REL-003 | Documentation Version Matrix   | バージョン対応表 |
| DOC-REL-004 | Documentation Change Record    | 変更履歴     |
| DOC-REL-005 | Documentation Maintenance Plan | 保守計画     |

この一覧は規格が要求する公式成果物一覧ではなく、26514と関連規格を実務に適用するための標準化案です。

## **11. トレーサビリティの設計**

利用者向け情報の品質を高めるためには、ソフトウェアの仕様とドキュメントの関係を追跡できるようにすることが重要です。

例えば、次のような関係を管理します。

## **Documentation Traceability**

**Requirement**

機能要求・非機能要求

**Use Case / Business Process**

業務・利用者タスク

**Software Design / UI / API**

設計・画面・API・データ

**Information Requirement**

利用者に必要な情報

**Information Topic**

操作・概念・参照

**Test Case**

情報の検証

**Documentation Release**

公開・バージョン管理

### **11.1 管理するトレーサビリティ**

| From                    | To                      | 管理する関係         |
| ----------------------- | ----------------------- | -------------- |
| Requirement             | Use Case                | 要求を実現する業務      |
| Use Case                | Task                    | 利用者が実施する操作     |
| Task                    | Information Requirement | 必要な説明情報        |
| Information Requirement | Topic                   | 説明するコンテンツ      |
| Topic                   | Software Element        | 説明対象の画面・API・機能 |
| Topic                   | Test Case               | 情報の検証          |
| Topic                   | Release                 | 公開バージョン        |

### **11.2 変更影響分析**

例えば、画面の入力項目が変更された場合には、次のような影響を追跡します。

1. 変更された画面項目を特定する。
2. 関連する業務タスクを特定する。
3. 関連する情報要求を特定する。
4. 関連する操作ガイドを特定する。
5. 関連するスクリーンショットを特定する。
6. 関連するFAQ・エラー説明を特定する。
7. 更新・レビュー・再検証する。

この仕組みがあれば、ドキュメントの更新漏れを減らせます。

## **12. レビュー・テスト・品質保証**

利用者向け情報は、文章が正しいだけでは不十分です。

利用者が実際に目的を達成できるかを検証する必要があります。

### **12.1 レビューの種類**

| レビュー        | 主な確認者     | 目的            |
| ----------- | --------- | ------------- |
| 技術レビュー      | 開発者・設計者   | 仕様・実装との整合性    |
| 業務レビュー      | 業務担当者     | 業務内容の正確性      |
| 編集レビュー      | 編集者       | 文章・表記の品質      |
| 構造レビュー      | 情報アーキテクト  | 情報構造・ナビゲーション  |
| ユーザビリティレビュー | UX担当者     | 利用者の理解・操作性    |
| セキュリティレビュー  | セキュリティ担当者 | 情報漏洩・危険な説明の防止 |

### **12.2 情報成果物のテスト**

次のような検証を実施します。

**A. 内容検証**

- 記載された機能が存在するか
- 操作手順が実行できるか
- 入力項目・パラメータが正しいか
- エラーコードが正しいか

**B. 構造検証**

- 必要な情報が存在するか
- 目次が正しいか
- 関連リンクが正しいか
- 検索できるか

**C. 表示検証**

- レイアウトが崩れないか
- 図表が適切に表示されるか
- スマートフォンで読めるか
- PDFとHTMLの内容が一致するか

**D. 利用者検証**

- 利用者が必要な情報を見つけられるか
- 手順を理解できるか
- タスクを完了できるか
- エラーから復旧できるか

### **12.3 推奨する品質指標**

以下は組織内で設定するKPIの例です。規格が定める数値基準ではありません。

| KPI                       | 測定方法                 |
| ------------------------- | -------------------- |
| Documentation Coverage    | 必要な情報要求に対する作成済み情報の割合 |
| Task Success Rate         | 情報を利用したタスク成功率        |
| Information Findability   | 必要な情報を発見できた割合        |
| Documentation Accuracy    | 技術レビューで正確と判定された割合    |
| Broken Link Rate          | 無効リンクの割合             |
| Documentation Defect Rate | 情報の不具合件数             |
| Update Lead Time          | ソフトウェア変更から情報更新までの時間  |
| Support Deflection        | 情報提供によって自己解決した割合     |

例えば、以下のような測定目標を設定できます。

- 必須情報のカバレッジ：100%
- 重大な内容不一致：0件
- 重要リンクの有効率：100%
- 重要業務タスクの検証：100%

## **13. アジャイル開発での適用**

26514はウォーターフォール専用ではありません。

アジャイル開発では、ISO/IEC/IEEE 26515:2018と組み合わせることが有効です。26515は、アジャイル環境で利用者向け情報を開発するプロセスを扱います。

[image](https://www.google.com/s2/favicons?domain=https://standards.ieee.org\&sz=32)

IEEE Standards Association+1



### **13.1 推奨する開発方法**

各スプリントでソフトウェア機能と利用者向け情報を並行して開発します。

```
Sprint
  |
  +-- Requirement Analysis
  |
  +-- Software Design
  |
  +-- Software Implementation
  |
  +-- Documentation Design
  |
  +-- Documentation Development
  |
  +-- Software Testing
  |
  +-- Documentation Testing
  |
  +-- Review
  |
  +-- Release
```

### **13.2 Definition of Doneに含める項目**

機能開発の完了条件に、次の項目を加えます。

- 利用者向け情報の必要性を評価した
- 必要な情報要求を定義した
- 操作・概念・リファレンス情報を更新した
- 画面・API・実装との整合性を確認した
- 関連リンクを確認した
- 情報のレビューを完了した
- 必要な利用者検証を完了した
- リリース対象バージョンを設定した

### **13.3 重要な考え方**

ドキュメントをスプリントの最後にまとめて作るのではなく、機能設計時点から情報設計を始めます。

これにより、情報不足や仕様変更による作り直しを減らせます。

## **14. AI・AIエージェントによる情報開発への適用**

ここは、従来の文書開発と大きく異なる可能性がある領域です。

AIを使えば、利用者向け情報の作成だけでなく、仕様との整合性検証、変更影響分析、複数形式への変換なども支援できます。

### **14.1 推奨するAI活用領域**

| 活動      | AIの活用                 |
| ------- | --------------------- |
| 利用者分析   | ペルソナ・利用者分類の案を生成       |
| タスク分析   | ユースケースから操作手順を抽出       |
| 情報要求分析  | 要求・仕様から必要な説明情報を抽出     |
| 情報設計    | 情報分類・目次・トピック構造の作成     |
| コンテンツ作成 | Markdown・HTML・FAQの生成  |
| API文書   | OpenAPIからReferenceを生成 |
| 整合性確認   | ソースコード・仕様と文書を比較       |
| 変更影響分析  | Git差分から更新対象を抽出        |
| 品質チェック  | 不足・矛盾・リンク切れを検出        |
| 翻訳      | 多言語翻訳・用語統一            |
| 保守      | 古い情報の検出・更新提案          |

### **14.2 推奨AIエージェント構成**

**Documentation Orchestrator**

計画・タスク分解・承認・実行管理

**Analysis Agent**

利用者・タスク・情報要求分析

**Architecture Agent**

情報構造・ナビゲーション設計

**Content Agent**

文書・ヘルプ・FAQ作成

**API Documentation Agent**

API情報の生成・検証

**Review Agent**

文章・構造・完全性レビュー

**Validation Agent**

実装・仕様との整合性検証

**Human Approval**

専門家による確認・承認

**Documentation Release**

生成・公開・変更管理

### **14.3 AIによる品質保証の重要事項**

AIが生成した文書を、そのまま正式な情報成果物にしてはいけません。

以下を必須にすることを推奨します。

1. 生成元となった要求・仕様・実装を記録する。
2. 根拠のない内容を生成しない。
3. 仕様にない動作を推測で補わない。
4. 重要な情報には根拠・出典を関連付ける。
5. 実際のソフトウェアで操作手順を検証する。
6. 重大な変更は人間が承認する。
7. 生成した文書のモデル・プロンプト・ツールのバージョンを記録する。

### **14.4 AI開発オーケストレーターとの連携**

情報成果物を、開発成果物の一部として管理する構成を推奨します。

例えば、以下の関係を持たせます。

```
Requirement
    |
    +-- Design
    |     |
    |     +-- UI Design
    |     +-- API Design
    |     +-- Data Design
    |
    +-- Documentation Design
          |
          +-- Audience
          +-- Task
          +-- Information Requirement
          +-- Information Architecture
          +-- Documentation Topic
          +-- Documentation Test
```

この構成にすると、要求・設計・実装・テスト・利用者向け情報を一貫して管理できます。

## **15. 導入時に作成する社内標準**

26514を継続的に使いこなすには、規格を参照するだけでは不十分です。

組織独自の標準・規約・テンプレートを整備することを推奨します。

| 標準・規約                                    | 内容          |
| ---------------------------------------- | ----------- |
| Information Development Standard         | 情報開発全般の標準   |
| Documentation Architecture Standard      | 情報構造・分類の標準  |
| Documentation Writing Standard           | 文章・用語・表記の標準 |
| Documentation Template Standard          | 文書テンプレート    |
| Documentation Quality Standard           | 品質要求・評価基準   |
| Documentation Review Standard            | レビュー方法      |
| Documentation Testing Standard           | 検証方法        |
| Documentation Versioning Standard        | バージョン管理     |
| Documentation Change Management Standard | 変更管理        |
| Documentation Localization Standard      | 翻訳・ローカライズ   |
| Documentation Accessibility Standard     | アクセシビリティ    |
| AI Documentation Development Standard    | AIによる情報開発   |

### **15.1 導入の優先順位**

一度にすべてを導入するより、段階的に整備する方が効果的です。

| 段階      | 整備内容                  |
| ------- | --------------------- |
| Phase 1 | 情報分類・利用者分析・タスク分析      |
| Phase 2 | 情報アーキテクチャ・テンプレート      |
| Phase 3 | 品質基準・レビュー・検証          |
| Phase 4 | トレーサビリティ・変更管理         |
| Phase 5 | Single Source・コンテンツ管理 |
| Phase 6 | AIによる生成・検証・自動化        |

最初に整備すべきものは、情報分類、利用者・タスク分析、情報構造、文書テンプレートの4つです。

## **16. 推奨するディレクトリ構成**

実際のソフトウェア開発プロジェクトで利用する場合、次のような構成を推奨します。

```
docs/
│
├── standards/
│   └── information-development/
│       ├── information-development-standard.md
│       ├── information-architecture-standard.md
│       ├── documentation-writing-standard.md
│       ├── documentation-quality-standard.md
│       ├── documentation-review-standard.md
│       ├── documentation-testing-standard.md
│       ├── documentation-versioning-standard.md
│       ├── documentation-localization-standard.md
│       └── ai-documentation-standard.md
│
├── information-architecture/
│   ├── audience-specification.md
│   ├── task-analysis.md
│   ├── information-requirements.md
│   ├── information-architecture.md
│   ├── navigation-design.md
│   └── information-model.md
│
├── user-documentation/
│   ├── overview/
│   ├── getting-started/
│   ├── concepts/
│   ├── tasks/
│   ├── reference/
│   ├── troubleshooting/
│   ├── administration/
│   └── faq/
│
├── api-documentation/
│   ├── api-reference/
│   ├── developer-guide/
│   └── examples/
│
├── templates/
│   ├── user-guide-template.md
│   ├── task-template.md
│   ├── concept-template.md
│   ├── reference-template.md
│   └── troubleshooting-template.md
│
└── quality/
    ├── review-checklist.md
    ├── validation-checklist.md
    ├── quality-metrics.md
    └── traceability.md
```

これはプロジェクト単位の構成例です。組織共通の標準は、プロジェクト固有の成果物とは分離して管理するのが望ましいです。

## **17. 参考情報・公式資料**

規格の理解を深めるために参照すべき情報源を整理しました。

### **17.1 中心となる規格**

| 規格                      | 公式情報                                                                          |
| ----------------------- | ----------------------------------------------------------------------------- |
| ISO/IEC/IEEE 26514:2022 | [ISO公式](https://www.iso.org/standard/77451.html?utm_source=chatgpt.com)       |
| IEC/IEEE 82079-1:2019   | [IEC公式](https://webstore.iec.ch/en/publication/29075?utm_source=chatgpt.com)  |
| ISO/IEC/IEEE 26511:2018 | [ISO公式](https://www.iso.org/standard/70879.html?utm_source=chatgpt.com)       |
| ISO/IEC/IEEE 26512:2026 | [IEEE公式](https://standards.ieee.org/ieee/26512/11893/?utm_source=chatgpt.com) |
| ISO/IEC/IEEE 26513:2026 | [ISO公式](https://www.iso.org/standard/89070.html?utm_source=chatgpt.com)       |
| ISO/IEC/IEEE 26515:2018 | [ISO公式](https://www.iso.org/standard/70880.html?utm_source=chatgpt.com)       |
| ISO/IEC/IEEE 26516:2026 | [ISO公式](https://www.iso.org/standard/87298.html?utm_source=chatgpt.com)       |
| ISO/IEC/IEEE 26531:2023 | [ISO公式](https://www.iso.org/standard/81703.html?utm_source=chatgpt.com)       |

### **17.2 関連規格**

- [ISO/IEC/IEEE 12207関連情報](https://www.iso.org/standard/63712.html?utm_source=chatgpt.com)
- [ISO/IEC/IEEE 15288関連情報](https://www.iso.org/standard/63711.html?utm_source=chatgpt.com)
- [ISO/IEC/IEEE 29148関連情報](https://www.iso.org/standard/68428.html?utm_source=chatgpt.com)
- [ISO 9241-210関連情報](https://www.iso.org/standard/77520.html?utm_source=chatgpt.com)
- [ISO/IEC 25010関連情報](https://www.iso.org/standard/35733.html?utm_source=chatgpt.com)

※規格の購入・利用に際しては、各公式ページで版・発行状態・適用範囲を再確認してください。規格の概要やプレビューだけでは、正式な適合性評価に必要な全文を確認できません。

## **18. 総合評価と最終的な推奨方針**

### **18.1 ISO/IEC/IEEE 26514の重要性**

26514は、ソフトウェアの利用者向け情報を体系的に設計・開発するための重要な規格です。

特に価値があるのは次の点です。

| 観点           | 評価    | 理由              |
| ------------ | ----- | --------------- |
| 利用者中心の設計     | 非常に重要 | 利用者・タスク分析を重視    |
| 情報構造の標準化     | 非常に重要 | 情報を体系的に分類できる    |
| 情報品質         | 非常に重要 | 正確性・完全性・利用性を考慮  |
| ソフトウェア開発との統合 | 非常に重要 | 開発ライフサイクル全体で扱う  |
| API情報        | 重要    | 開発者向け情報にも適用可能   |
| AI・チャットボット   | 重要    | 新しい情報提供方法に対応    |
| 多言語対応        | 重要    | 翻訳・ローカライズを考慮    |
| コンテンツ再利用     | 非常に重要 | 26531との組み合わせで強化 |

### **18.2 優先的に組み合わせる規格**

私の推奨は、次の組み合わせです。

## **推奨規格セット**

中核

**ISO/IEC/IEEE 26514:2022**

利用者向け情報の設計・開発

**ISO/IEC/IEEE 26531:2023**

コンテンツ管理・再利用・Single Source

**ISO/IEC/IEEE 26513:2026**

レビュー・テスト・品質保証

**ISO/IEC/IEEE 26511:2018**

情報開発の組織管理・計画

**IEC/IEEE 82079-1:2019**

使用情報の一般原則

**ISO/IEC/IEEE 26515:2018**

アジャイル開発との統合

**ISO/IEC/IEEE 26516:2026**

操作動画の設計・制作

**ISO/IEC/IEEE 12207 / 15288**

ソフトウェア・システムライフサイクルとの統合

### **18.3 特に重要な設計方針**

実務に適用する場合、以下の10項目を基本原則とすることを推奨します。

1. 利用者向け情報をソフトウェア開発の正式な成果物として扱う。
2. 利用者の分類とタスク分析を実施してから情報を設計する。
3. 概念・操作・リファレンス・トラブルシューティングを分離して設計する。
4. 情報を再利用可能な小さなコンテンツ単位で管理する。
5. ソフトウェアの要求・設計・実装とのトレーサビリティを確保する。
6. 情報の正確性・完全性・一貫性・利用性を検証する。
7. ソフトウェアの変更と情報の変更を一緒に管理する。
8. API・Web Help・動画・チャットボットなど複数の提供形式を考慮する。
9. 翻訳・アクセシビリティ・セキュリティを初期設計から考慮する。
10. AIを活用する場合も、根拠・検証・承認・バージョン管理を必須にする。

## **19. このガイドラインの位置付け**

今回の内容は、ISO/IEC/IEEE 26514:2022の公開情報・プレビューと関連規格を基礎として、実務に適用できるように再構成したものです。

次の区別を明確にして利用してください。

| 区分       | 意味                      |
| -------- | ----------------------- |
| 規格要求     | 規格原文に記載された要求事項          |
| 規格推奨     | 規格に記載された推奨事項            |
| 実務ガイドライン | 規格を実務に適用するための具体的方法      |
| 独自提案     | 成果物体系・テンプレート・KPIなどの追加設計 |

このガイドラインは規格原文の代替ではなく、規格を使いこなすための実践的な補助資料として位置付けるのが適切です。

## **20. 保存するファイル名の推奨**

今回の内容を独立したガイドラインとして保存するなら、次のファイル名を推奨します。

第一候補

`iso-iec-ieee-26514-practical-guideline.md`

ISO/IEC/IEEE 26514 実践ガイドライン

docs/references/software-documentation-standard/

**iso-iec-ieee-26514-practical-guideline.md**

&#x20;コピー

関連資料も体系的に保存する場合は、次の構成が適切です。

```
software-documentation-standard/
│
├── README.md
│
├── iso-iec-ieee-26514-practical-guideline.md
│
├── related-standards/
│   ├── iso-iec-ieee-26511-guideline.md
│   ├── iso-iec-ieee-26512-guideline.md
│   ├── iso-iec-ieee-26513-guideline.md
│   ├── iso-iec-ieee-26515-guideline.md
│   ├── iso-iec-ieee-26516-guideline.md
│   ├── iso-iec-ieee-26531-guideline.md
│   └── iec-ieee-82079-1-guideline.md
│
├── implementation/
│   ├── information-development-process.md
│   ├── information-architecture-standard.md
│   ├── documentation-quality-standard.md
│   ├── documentation-review-standard.md
│   └── documentation-traceability-standard.md
│
└── templates/
    ├── audience-specification-template.md
    ├── task-analysis-template.md
    ├── information-requirements-template.md
    ├── information-architecture-template.md
    └── documentation-topic-template.md
```

**最終的な推奨：** 26514を単独のマニュアル作成規格として導入するのではなく、26511・26513・26531・82079-1と組み合わせて、組織全体の「利用者向け情報の開発・管理標準」を構築することが最も効果的です。

特に、要求・設計・実装・テスト・利用者向け情報を一つのトレーサビリティ体系で管理し、AIによる生成と検証まで組み込む構成を目指すことを推奨します。