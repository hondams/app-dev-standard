# **KerML (Kernel Modeling Language) 実践ガイドライン**

KerML（Kernel Modeling Language）について、OMG（Object Management Group）の標準仕様を中心に、関連するSysML v2、モデル駆動開発、メタモデリング、形式的なモデル表現、モデル交換・相互運用性などを含めて整理します。

KerMLを単なるモデリング記法として理解するのではなく、**SysML v2を支える共通の言語基盤・意味論・メタモデルとして理解し、実際のシステムモデリングに活用できること**を目標とします。

本ガイドラインでは、次の観点を重視します。

1. KerMLの目的、位置付け、設計思想
2. OMG標準仕様と関連標準の体系
3. KerMLの言語構造、メタモデル、意味論
4. KerMLの構文とテキスト表現
5. 型、特徴、関係、振る舞い、制約などのモデル要素
6. SysML v2との関係と役割分担
7. モデルの構築、検証、管理、再利用
8. ツール、API、モデル交換、相互運用性
9. 実務での適用手順と品質管理
10. 導入・運用のための標準化指針

特に、KerMLとSysML v2を混同しないこと、また、KerMLの抽象的な言語基盤と、実際のシステムを表現するモデルを明確に区別することが重要です。

# **1. KerMLの基本概念と位置付け**

## **1.1 KerMLとは**

**KerML（Kernel Modeling Language）** は、システムやその構成要素、関係、振る舞いなどを、アプリケーションに依存しない形で記述するための汎用モデリング言語です。

標準化団体 Object Management Group (OMG) によって策定されています。

KerMLの主な目的は次のとおりです。

- モデリング言語の共通基盤を提供する。
- モデルの構造と意味を厳密に定義する。
- モデルを数学的・論理的に解釈できるようにする。
- 異なるモデリング言語間で概念を共有できるようにする。
- モデルの再利用、拡張、交換を可能にする。
- モデルの機械的な解析、検証、実行を支援する。

KerMLは、特定の業界やアプリケーションに限定されない言語です。

例えば、次のような対象を共通の基盤で表現できます。

- ソフトウェアシステム
- ハードウェアシステム
- 組込みシステム
- 情報システム
- サイバーフィジカルシステム
- 業務システム
- 物理的なシステム
- 仮想的なシステム
- システムを構成する構造と振る舞い

重要なのは、KerMLが単に図を描くための言語ではないということです。

モデルの構文だけでなく、抽象構文（Abstract Syntax）と意味論（Semantics）を規定している点が大きな特徴です。

[image](https://www.google.com/s2/favicons?domain=https://www.omg.org\&sz=32)

omg.org+2



## **1.2 KerMLが必要になった背景**

従来のモデリングでは、次のような問題がありました。

| 問題       | 内容                       |
| -------- | ------------------------ |
| 意味の曖昧さ   | 同じ図でも解釈が異なる              |
| ツール依存    | 特定のモデリングツールに依存する         |
| モデル交換    | 異なるツール間で情報を完全に交換しにくい     |
| 表現の不統一   | 構造、振る舞い、関係などの概念が統一されていない |
| 機械処理の難しさ | 図の情報を自動的に解析・検証しにくい       |
| 拡張性      | 特定用途の言語を体系的に構築しにくい       |

KerMLは、これらの課題に対して、モデリング言語そのものの基盤を標準化するアプローチを採用しています。

特に、意味論をモデルライブラリと数学的な基礎によって定義することが重要です。

## **1.3 KerMLの位置付け**

KerMLを理解するうえで、最も重要なのがSysML v2との関係です。

## **モデリング言語の階層構造**

**アプリケーション・ドメイン**

航空宇宙・自動車・医療・ソフトウェア・製造など

**SysML v2 / ドメイン固有モデリング言語**

要求・構造・振る舞い・インターフェース・分析・検証

**KerML**

共通メタモデル・構文・意味論・基本的なモデリング概念

**数学的・論理的基礎**

分類・関係・論理的解釈・形式的意味論

この図は概念的な依存関係を表しています。実際の規格では、SysML v2の抽象構文がKerMLの抽象構文をインポートし、特殊化する構造になっています。

### **KerMLとSysML v2の違い**

| 比較項目     | KerML         | SysML v2    |
| -------- | ------------- | ----------- |
| 主目的      | モデリング言語の基盤    | システムモデリング   |
| 適用範囲     | アプリケーション非依存   | システム工学      |
| メタモデル    | 基本的なモデリング概念   | KerMLを拡張    |
| 要求管理     | 専用の要求モデル機能はない | 対応          |
| システム構造   | 基本的な構造表現      | システム向けに拡張   |
| 振る舞い     | 基本的な振る舞い表現    | システム向けに拡張   |
| グラフィカル表現 | 標準の具体構文はテキスト  | テキストとグラフィカル |
| 拡張言語の基盤  | 主要な役割         | KerMLを利用    |

**実務上の原則：**

- KerMLは、モデリング言語の基盤として理解する。
- SysML v2は、システムをモデル化するための言語として利用する。
- システム要求やシステムアーキテクチャを記述する場合、通常はSysML v2を使用する。
- 独自のモデリング言語やドメイン固有言語を構築する場合、KerMLの利用を検討する。

[image](https://www.google.com/s2/favicons?domain=https://www.omg.org\&sz=32)

omg.org+2

# **2. OMG標準仕様と関連標準**

## **2.1 KerMLの標準化状況**

2026年12月20日時点で確認できる正式版は次のとおりです。

**Kernel Modeling Language**

正式規格

# **KerML 1.0**

- 標準化団体：OMG
- 正式採択：2025年
- 正式版公開：2025年9月
- 仕様書の文書番号：formal/26-03-01
- 仕様書の編集更新：2026年3月

  仕様書の正式版番号と文書の編集更新日を区別してください。

  [OMG KerML 1.0 公式仕様](https://www.omg.org/spec/KerML/1.0?utm_source=chatgpt.com)[KerML 1.0 仕様書 PDF](https://www.omg.org/spec/KerML/1.0/PDF?utm_source=chatgpt.com)

[image](https://www.google.com/s2/favicons?domain=https://www.omg.org\&sz=32)

omg.org+2

## **2.2 関連するOMG標準**

KerMLを理解・活用するためには、以下の標準を関連付けて理解する必要があります。

| 標準                       | 役割            | 重要度 |
| ------------------------ | ------------- | --- |
| KerML 1.0                | モデリング言語の基盤    | 必須  |
| SysML v2.0               | システムモデリング     | 必須  |
| Systems Modeling API 1.0 | モデル操作・交換・連携   | 高   |
| UML 2.x                  | オブジェクト指向モデリング | 参考  |
| MOF                      | メタモデル定義の基礎    | 高   |
| XMI                      | モデル交換         | 高   |
| OCL                      | 制約表現          | 参考  |
| Alf                      | アクション言語       | 参考  |

### **特に重要な3つの規格**

**① KerML 1.0**

Kernel Modeling Language

モデリング言語の基盤を定義します。

[公式仕様](https://www.omg.org/spec/KerML/1.0?utm_source=chatgpt.com)

**② SysML 2.0**

Systems Modeling Language

KerMLを拡張し、システム要求、構造、振る舞い、分析、検証などを扱います。

[公式仕様](https://www.omg.org/spec/SysML/2.0?utm_source=chatgpt.com)

**③ Systems Modeling API 1.0**

Systems Modeling API and Services

モデルを外部ツールやエンジニアリング環境から操作するための標準APIを定義します。

[公式仕様](https://www.omg.org/spec/SystemsModelingAPI/1.0?utm_source=chatgpt.com)

[image](https://www.google.com/s2/favicons?domain=https://www.omg.org\&sz=32)

omg.org+3

## **2.3 規格を読む順番**

おすすめの学習順序は次のとおりです。

1. KerML 1.0：Scope、Introduction、Language Architecture
2. KerML 1.0：Language Description
3. KerML 1.0：Metamodel
4. KerML 1.0：Model Libraries
5. KerML 1.0：Model Interchange
6. SysML v2.0：Language Specification
7. Systems Modeling API and Services
8. 必要に応じてMOF、XMI、OCLなどを学習する

特に、仕様書の第7章と第8章を混同しないことが大切です。

- 第7章：利用者の視点での言語の説明（Informative）
- 第8章：実装の基準となるメタモデル（Normative）
- 第9章：標準モデルライブラリ（Normative）
- 第10章：モデル交換形式（Normative）

規格準拠のツールや独自言語を開発する場合は、第8章から第10章を重視します。

[image](https://www.google.com/s2/favicons?domain=https://www.omg.org\&sz=32)

omg.org+1



# **3. KerMLの言語アーキテクチャ**

KerMLの内部構造を理解することは、KerMLを使いこなすための最重要事項です。

## **3.1 3つのレイヤー**

KerMLは、次の3つのレイヤーで構成されています。

**Layer 1：Root**

# **Root Layer**

モデルを構成・整理する基盤

- Elements
- Relationships
- Dependencies
- Annotations
- Namespaces

**Layer 2：Core**

# **Core Layer**

分類・型・特徴を表現する基本概念

- Types
- Classifiers
- Features
- Specialization
- Feature Membership

**Layer 3：Kernel**

# **Kernel Layer**

実際のモデル表現に必要な概念

- DataTypes
- Classes
- Structures
- Associations
- Connectors
- Behaviors
- Functions
- Expressions
- Interactions
- Multiplicities
- Metadata
- Packages

[image](https://www.google.com/s2/favicons?domain=https://www.omg.org\&sz=32)

omg.org+1

### **① Root Layer**

Root Layerは、モデルを構成する最も基本的な要素を定義します。

**Elements**

モデルを構成する要素です。

**Relationships**

要素同士の関係を表します。

**Dependencies**

要素間の依存関係を表します。

**Annotations**

要素に対する注釈や説明などを表します。

**Namespaces**

モデル要素の名前空間を定義し、モデルの整理と名前解決を可能にします。

Root Layerそのものは、モデル対象のシステムに対する意味論を持つレイヤーではありません。モデルの構造を成立させる基盤です。

### **② Core Layer**

Core Layerは、KerMLの意味論を構築する中心的な部分です。

重要な概念は次のとおりです。

- Type
- Classifier
- Feature
- Specialization
- Subclassification
- Feature Membership
- Feature Typing
- Subsetting
- Redefinition
- Feature Chaining
- Feature Inverting

これらを理解することで、モデル要素が何を表現し、どのように分類され、他の要素とどう関係するかを理解できます。

### **③ Kernel Layer**

Kernel Layerは、実際のモデル構築に利用する高度な概念を定義します。

例えば、次のようなモデルを構築できます。

- データ型モデル
- クラスモデル
- 構造モデル
- 関連モデル
- 接続モデル
- 振る舞いモデル
- 関数モデル
- 相互作用モデル
- 数量制約モデル

重要なのは、Kernel Layerの構造的な要素がCore Layerの概念を利用して定義されていることです。

## **3.2 メタモデルと意味論の関係**

KerMLでは、次の3つを明確に区別します。

| 要素              | 意味                |
| --------------- | ----------------- |
| Concrete Syntax | 人間が記述する具体的な構文     |
| Abstract Syntax | モデルを構成する抽象的な要素と関係 |
| Semantics       | モデルが何を意味するか       |

例えば、あるモデルをテキストで記述した場合、次の処理を考えます。

**Concrete Syntax**

KerMLテキスト

**Abstract Syntax**

MOFベースのメタモデルに対応する構造

**Semantic Interpretation**

モデルの意味論的な解釈

**Modeled System**

表現対象となるシステムについての記述・仕様

この仕組みにより、同じモデルに対してツールが一貫した解釈を行えるようになります。

なお、Concrete SyntaxからAbstract Syntaxへの変換はパーサーによる処理であり、意味論の解釈はその後の別の段階です。構文解析に成功しただけでは、意味的に正しいモデルとは限りません。

[image](https://www.google.com/s2/favicons?domain=https://www.omg.org\&sz=32)

omg.org+1



# **4. KerMLの主要なモデリング概念**

ここからは、実際にKerMLを理解するための主要概念を整理します。

## **4.1 Element（要素）**

Elementは、モデルを構成する基本単位です。

モデルには、さまざまな種類のElementが存在します。

例えば、

- Package
- Type
- Feature
- Relationship
- Association
- Behavior
- Function

などです。

Elementを単なるテキスト上の宣言と考えてはいけません。

モデル上のElementは、抽象構文における識別可能なモデル要素です。

## **4.2 Relationship（関係）**

Relationshipは、複数のElement間の関係を表す要素です。

重要な特徴は以下です。

- 2つ以上の要素を関係付けることができる。
- 関係する要素には順序が存在する。
- 関係によって方向性が定義される場合がある。
- Relationship自体も別のRelationshipの対象になり得る。

したがって、モデルは単純なツリーではなく、要素と関係から構成されるグラフとして理解する必要があります。

## **4.3 Namespace（名前空間）**

Namespaceは、Elementの名前を管理する仕組みです。

役割は次のとおりです。

- モデル要素の整理
- 名前の重複回避
- 要素の参照
- モデルの分割
- 他のモデルのインポート
- モデルの再利用

大規模なモデルでは、Namespaceの設計が非常に重要になります。

## **4.4 Type（型）**

Typeは、モデル対象を分類するための基本概念です。

例えば、

- Vehicle
- Engine
- Sensor
- Controller
- SoftwareComponent

といった概念を型として定義できます。

Typeは単なるプログラミング言語のクラスではありません。

KerMLでは、対象となるものを分類し、その特徴や関係を規定する意味論的な役割を持ちます。

## **4.5 Classifier（分類子）**

Classifierは、Typeの具体的な種類の一つです。

対象を分類し、その分類に属するものを規定します。

例えば、

- Class
- Structure
- Association

などの概念を理解する際に重要です。

## **4.6 Feature（特徴）**

Featureは、Typeに関連付けられる特徴や関係を表す概念です。

例えば、VehicleというTypeに対して、

- speed
- mass
- engine
- passengers

といったFeatureを定義できます。

Featureは属性だけを意味するわけではありません。

他の対象との関係、値、数量、振る舞いに関係する要素なども表現します。

### **TypeとFeatureの関係**

**Vehicle : Type**

**speed**

Feature

**mass**

Feature

**engine**

Feature

**passengers**

Feature

## **4.7 Specialization（特殊化）**

Specializationは、あるTypeを別のTypeの特殊化として定義する仕組みです。

例えば、

- Vehicle
- Car
- ElectricCar

という分類関係を表現できます。

概念的には次のようになります。

**Vehicle**

**Car**

**ElectricCar**

特殊化による分類階層の概念図

特殊化により、上位Typeの特徴や制約を下位Typeに引き継ぐことができます。

## **4.8 Subsetting（部分集合化）**

Subsettingは、Feature間に包含関係を定義するための仕組みです。

あるFeatureが別のFeatureの部分集合となる関係を表します。

単純な継承とは異なります。

## **4.9 Redefinition（再定義）**

Redefinitionは、既存のFeatureを特殊化したTypeなどで再定義する仕組みです。

例えば、上位Typeで定義されたFeatureを下位Typeで、より具体的な意味や制約を持つFeatureとして再定義できます。

## **4.10 Association（関連）**

Associationは、複数の対象間の関係を表現するための概念です。

例えば、

- VehicleとEngine
- PersonとOrganization
- SensorとController

などの関係を表現できます。

## **4.11 Connector（接続）**

Connectorは、構造内のFeature同士を接続するための概念です。

例えば、

- センサーと制御装置の接続
- コンポーネント間のデータ経路
- システム内部の接続構造

などに利用できます。

AssociationとConnectorは、どちらも関係に関係しますが、同じものではありません。

Associationは対象間のリンクの型を定義する側面があり、Connectorは構造内のFeature間の接続を表す側面があります。

## **4.12 Behavior（振る舞い）**

Behaviorは、システムや対象が実行する振る舞いを表現します。

例えば、

- StartEngine
- MeasureTemperature
- CalculateSpeed
- ControlMotor

などです。

Behaviorには、実行に関係するStepなどを定義できます。

## **4.13 Function（関数）**

Functionは、入力から出力を導く処理や計算を定義する概念です。

例えば、

- 速度の計算
- 温度変換
- エネルギー計算
- 数値演算

などに利用できます。

Behaviorが実行される振る舞いを表現するのに対して、Functionは計算や値の導出を表現する用途に適しています。

## **4.14 Expression（式）**

Expressionは、値や条件を表現する仕組みです。

例えば、

- 算術演算
- 比較演算
- 論理演算
- 関数呼び出し
- 値の参照

などです。

## **4.15 Multiplicity（多重度）**

Multiplicityは、Featureなどが持つ値や対象の個数の範囲を定義する概念です。

例えば、

- 1つだけ
- 0個以上
- 1個以上
- 2～5個

といった制約です。

## **4.16 Metadata（メタデータ）**

Metadataは、モデル要素に対して追加的な情報を関連付けるための仕組みです。

例えば、

- 作成者
- 分類
- 管理情報
- 独自の属性
- モデル管理用の情報

などに利用できます。

ただし、Metadataを利用して独自の意味を付与する場合は、その意味や適用ルールを明確に定義する必要があります。

以上の概念はKerMLの第7章で利用者向けに説明され、第8章で正式な抽象構文と意味論が規定されています。

[image](https://www.google.com/s2/favicons?domain=https://www.omg.org\&sz=32)

omg.org+1



# **5. KerMLのテキスト表現**

## **5.1 テキスト表現の重要性**

KerMLは標準のテキスト表記を持っています。

SysML v2のテキスト表記と似ている部分がありますが、両者は別の言語仕様です。

特に、SysML v2で使用する構文を、そのままKerMLの構文として扱わないようにしてください。

KerMLのテキスト表記は、次の用途に適しています。

- モデルの作成
- Gitによるバージョン管理
- 差分比較
- レビュー
- 自動生成
- 静的解析
- モデル交換

## **5.2 基本的な構文例**

以下はKerMLの概念を理解するための簡略化した例です。実際に利用する際は、使用するKerML 1.0の文法とライブラリに照らして構文検証してください。

**Packageの例**

```
package VehicleModel {
    // Vehicle-related model elements
}
```

**Classの例**

```
package VehicleModel {

    class Vehicle {
        feature speed;
        feature mass;
    }
}
```

**型を指定するFeatureの概念例**

```
package VehicleModel {

    datatype SpeedValue;

    class Vehicle {
        feature speed : SpeedValue;
    }
}
```

**Specializationの概念例**

```
package VehicleModel {

    class Vehicle;

    class Car specializes Vehicle;

    class ElectricCar specializes Car;
}
```

これらは学習用の例であり、規格適合を保証する完成モデルではありません。

## **5.3 構文設計で注意すること**

| 項目           | ガイドライン          |
| ------------ | --------------- |
| Package      | モデルの論理的な単位で分割する |
| Namespace    | 名前の衝突を防止する      |
| Import       | 必要なモデルだけを参照する   |
| Type         | 分類の意味を明確にする     |
| Feature      | 役割と型を明確にする      |
| Relationship | 関係の方向と意味を明確にする  |
| Multiplicity | 個数の制約を明示する      |
| Annotation   | 補足情報を適切に付与する    |
| Naming       | 組織内の命名規則を統一する   |

## **5.4 構文の学習方法**

KerMLの構文をすべて暗記する必要はありません。

次の順序で学習することを推奨します。

1. PackageとNamespace
2. ElementとRelationship
3. TypeとClassifier
4. FeatureとFeature Typing
5. Specialization
6. Association
7. StructureとConnector
8. BehaviorとStep
9. FunctionとExpression
10. MultiplicityとMetadata

構文の正確性が必要な場合は、OMG仕様書の第8.2章と公式のBNFを参照してください。

[image](https://www.google.com/s2/favicons?domain=https://www.omg.org\&sz=32)

omg.org+2



# **6. KerMLの意味論と形式的基礎**

ここはKerMLを単なる構造記述言語として扱わないために、特に重要な章です。

## **6.1 意味論とは**

意味論（Semantics）とは、モデルに記述された内容が何を意味するかを定義するものです。

例えば、次のモデルを考えます。

```
Vehicle
 ├── speed
 ├── mass
 └── engine
```

この構造だけでは、実際の意味は完全には決まりません。

- Vehicleは何を分類しているのか。
- speedはどのような値なのか。
- massの単位は何なのか。
- engineはどのような対象なのか。
- engineは必須なのか。
- Vehicleとengineはどのような関係なのか。

こうした意味を定義するために、KerMLは意味論を規定しています。

## **6.2 数学的意味論**

KerMLのCore Layerは、形式的な数学的意味論を基礎としています。

特に、モデルを数学的な対象として解釈できるようにすることで、一貫したモデル解釈を可能にします。

重要な考え方は以下です。

- Typeによる分類
- Featureによる特徴や関係の表現
- Specializationによる型の階層化
- 制約によるモデルの妥当性の定義
- 数学的な論理による意味の解釈

KerMLの形式的意味論を理解する際は、単に構文が正しいかどうかではなく、モデルが表現する命題や制約が何であるかを理解する必要があります。

## **6.3 Semantic Library**

KerMLの重要な特徴として、Semantic Libraryがあります。

Semantic Libraryは、KerMLの意味を定義するための標準モデルライブラリです。

重要な点は、Semantic Library自身もKerMLで記述されていることです。

つまり、KerMLの意味を定義するために、KerMLで記述されたモデルを使用します。

この構造によって、モデルの意味をライブラリとして明示的に管理できます。

## **6.4 意味論の3層構造**

| レイヤー   | 意味論の基盤                        |
| ------ | ----------------------------- |
| Root   | 構文上の基盤。対象システムに対する直接的な意味論は持たない |
| Core   | 数学的意味論                        |
| Kernel | Semantic Libraryとの関係によって意味を定義 |

この3層構造を理解することが重要です。

## **6.5 モデルの妥当性**

モデルの妥当性は、少なくとも以下の観点で確認します。

1. 構文が正しいこと。
2. 抽象構文の構造に適合していること。
3. 型と特殊化の関係が正しいこと。
4. 必要なSemantic Libraryとの関係が成立していること。
5. FeatureやRelationshipの制約を満たしていること。
6. モデルの意味が要求や設計意図に適合していること。

**構文検証と意味論検証を別々に管理すること**を推奨します。

[image](https://www.google.com/s2/favicons?domain=https://www.omg.org\&sz=32)

omg.org+1

# **7. KerML標準モデルライブラリ**

## **7.1 モデルライブラリとは**

モデルライブラリは、複数のモデルで再利用できるモデル要素の集合です。

KerMLには、次の3つの標準モデルライブラリがあります。

**1. Semantic Library**

意味論の基盤

KerMLのモデル要素の意味を定義するためのライブラリ。

**2. Data Type Library**

データ型

標準的なデータ型を提供するライブラリ。

**3. Function Library**

関数

標準データ型に対する関数を提供するライブラリ。

[image](https://www.google.com/s2/favicons?domain=https://www.omg.org\&sz=32)

omg.org+1

## **7.2 Semantic Library**

Semantic Libraryは、KerMLの意味論を支える最も重要なライブラリです。

代表的な概念として、次のものがあります。

- Anything
- DataValue
- things
- dataValues
- SelfLinks
- 構造や関連に関係する基本的な意味モデル

例えば、Anythingは最も一般的なClassifierとして位置付けられます。

各モデルのTypeやFeatureは、標準ライブラリに定義された基本的な概念との特殊化関係を通して意味を持ちます。

## **7.3 Data Type Library**

Data Type Libraryは、データの型を共通化するためのライブラリです。

数値、文字列、真偽値など、データ表現の基礎を提供します。

独自のDataTypeを定義する場合には、標準ライブラリの構造を理解し、適切な型を特殊化することが重要です。

## **7.4 Function Library**

Function Libraryは、データ型に対する関数を提供します。

標準関数を再利用することで、独自モデルで同じ処理を繰り返し定義する必要がなくなります。

## **7.5 ライブラリ利用の原則**

- 標準ライブラリを優先して利用する。
- 同じ意味の型や関数を独自に重複定義しない。
- 独自ライブラリと標準ライブラリを区別する。
- ライブラリのバージョンを管理する。
- 標準ライブラリを直接改変しない。
- 独自拡張は別のPackageとして管理する。

# **8. モデル交換と相互運用性**

KerMLの大きな目的の一つが、異なるツール間でモデルを交換できるようにすることです。

## **8.1 標準的な交換形式**

KerML 1.0では、次のモデル交換形式が定義されています。

| 形式                     | 拡張子      | 用途           |
| ---------------------- | -------- | ------------ |
| KerML Textual Notation | `.kerml` | テキスト形式       |
| JSON                   | `.json`  | 機械処理・データ交換   |
| XMI                    | `.xmi`   | MOFベースのモデル交換 |
| KerML Project Archive  | `.kpar`  | プロジェクト単位の交換  |

注意点として、すべてのツールがすべての形式を実装するとは限りません。

規格では、適合するKerMLモデリングツールに対して、少なくともテキスト形式またはJSON形式のいずれかを利用したインポート・エクスポート能力が要求されています。

XMIについても、対応状況を確認する必要があります。

[image](https://www.google.com/s2/favicons?domain=https://www.omg.org\&sz=32)

omg.org+1



## **8.2 KPARとは**

KPARはKerML Project Archiveです。

複数のモデルファイルとプロジェクト情報をZIP形式でまとめたものです。

基本的な構成は以下のとおりです。

```
vehicle-model.kpar
│
├── .project.json
├── .meta.json
│
├── VehicleModel.kerml
├── EngineModel.kerml
└── SensorModel.kerml
```

これは概念的な構成例です。

KPARでは、以下のような情報を管理します。

- プロジェクト名
- バージョン
- 説明
- 使用している他のプロジェクト
- バージョン制約
- モデルファイル
- メタデータ

## **8.3 プロジェクト間の依存関係**

モデルを再利用する場合、参照するプロジェクトのバージョンを管理する必要があります。

例えば、

```
VehicleProject
    |
    +-- uses CommonModel
    |
    +-- uses EngineModel
    |
    +-- uses SensorModel
```

このとき、CommonModelなどの変更がVehicleProjectに与える影響を管理します。

推奨事項：

- プロジェクトに一意な識別子を設定する。
- バージョンを管理する。
- 依存先を明示する。
- バージョン制約を設定する。
- 依存関係の変更を記録する。
- インポート時に依存先の整合性を検証する。

# **9. KerMLとツール・開発環境**

## **9.1 公式リファレンス実装**

KerMLとSysML v2を学習するうえで重要なリソースが、OMG Systems Modeling Communityの公開リポジトリです。

[githubassets (Github Assets) · GitHub](https://images.openai.com/static-rsc-4/F9U1veAIKdCYOtZUfAZzkF4IHYfOr8InYpjzVHr61dGxZv44051FdihRyujSkFFrP9Sm6_8mIDh2BN1pnbA3w1OaLiabw4e64ASFUtLCo8uvxGO62tfVRA83xxcbloFO_rUX_7gE7xPut2DYrCoJnigteniL1iPQ3nwPgFveR2Y?purpose=inline)

**Systems-Modeling / SysML-v2-Release**

SysML v2 / KerMLの仕様書、モデルライブラリ、サンプル、Pilot Implementation関連資料

[GitHub公式リポジトリ](https://github.com/Systems-Modeling/SysML-v2-Release?utm_source=chatgpt.com)

このリポジトリには、次のような学習・検証資材があります。

| ディレクトリ・資材       | 用途           |
| --------------- | ------------ |
| `doc/`          | 仕様書・解説資料     |
| `bnf/`          | テキスト構文の文法    |
| `kerml/`        | KerMLモデル関連資材 |
| `sysml/`        | SysMLモデル関連資材 |
| `install/`      | エディターなどの導入資料 |
| Model Libraries | 標準ライブラリ      |
| Examples        | サンプルモデル      |

このリポジトリは、OMGの規範仕様そのものと、実装・サンプルを区別して利用してください。

[image](https://www.google.com/s2/favicons?domain=https://github.com\&sz=32)

GitHub+1



## **9.2 利用できる環境**

主な選択肢は次のとおりです。

- EclipseベースのKerML/SysMLエディター
- JupyterLab向けSysMLカーネル
- SysML v2対応の商用モデリングツール
- KerML/SysML v2のモデル交換に対応した独自ツール

特に、ツールを選定する際には、KerML 1.0の対応状況とSysML v2.0の対応状況を分けて確認してください。

また、Pilot Implementationの最新機能と、正式規格への適合性は同一ではありません。

# **10. KerMLを利用したモデリングの実践方法**

ここからは、KerMLを実際の開発・設計活動で利用する場合のガイドラインです。

## **10.1 モデリングの基本方針**

KerMLを利用する際は、最初にモデルの目的を明確にします。

モデルを作ること自体を目的にしてはいけません。

モデルによって何を明確にし、何を検証し、どのような成果物を作成するのかを決定します。

### **推奨するモデリング方針**

| 方針    | 内容                         |
| ----- | -------------------------- |
| 目的指向  | モデルの利用目的を明確にする             |
| 意味重視  | 構文よりもモデルの意味を重視する           |
| 標準優先  | OMG標準の概念とライブラリを優先する        |
| 再利用   | 共通モデルをライブラリ化する             |
| 分割管理  | PackageとNamespaceでモデルを分割する |
| 一貫性   | 同じ概念を複数の意味で使用しない           |
| 検証可能性 | モデルの妥当性を検証できるようにする         |
| 追跡可能性 | モデルの根拠や依存関係を管理する           |
| 相互運用性 | 標準形式による交換を考慮する             |
| 拡張性   | 独自の拡張を標準部分から分離する           |

## **10.2 モデリングの標準プロセス**

以下の順序で進めることを推奨します。

1. **Step 1：モデリング目的の定義**

   対象システム、利用目的、モデル化する範囲、成果物を定義します。
2. **Step 2：モデル構造の設計**

   Package、Namespace、プロジェクト構成を設計します。
3. **Step 3：基本要素の定義**

   Type、Classifier、Featureを定義します。
4. **Step 4：関係の定義**

   Specialization、Association、Connectorなどを定義します。
5. **Step 5：振る舞いと計算の定義**

   Behavior、Function、Expressionなどを定義します。
6. **Step 6：制約と意味の定義**

   Multiplicity、制約、Semantic Libraryとの関係を確認します。
7. **Step 7：モデルの検証**

   構文、抽象構文、意味論、整合性を検証します。
8. **Step 8：成果物の生成**

   テキスト、JSON、XMI、KPARなどを必要に応じて出力します。
9. **Step 9：レビューと承認**

   モデルの内容、妥当性、根拠、変更履歴を確認します。
10. **Step 10：保守と再利用**

    ライブラリ化、バージョン管理、依存関係管理を実施します。

## **10.3 モデルの分割方針**

大規模なモデルを単一Packageに集約することは避けます。

例えば、車両システムを対象にする場合、以下のように分割できます。

```
VehicleModel/
│
├── Common/
│   ├── CommonTypes.kerml
│   └── CommonFeatures.kerml
│
├── Structure/
│   ├── Vehicle.kerml
│   ├── Engine.kerml
│   ├── Sensor.kerml
│   └── Controller.kerml
│
├── Relationships/
│   ├── Associations.kerml
│   └── Connectors.kerml
│
├── Behavior/
│   ├── VehicleBehavior.kerml
│   └── EngineBehavior.kerml
│
├── Functions/
│   └── VehicleFunctions.kerml
│
└── Constraints/
    └── VehicleConstraints.kerml
```

これは推奨する管理構成例であり、KerMLが要求する固定のディレクトリ構造ではありません。

### **分割時のルール**

- 共通で利用する概念はCommonに集約する。
- 構造と振る舞いを必要に応じて分離する。
- モデル間の依存関係を明示する。
- 循環依存を極力避ける。
- 変更頻度や管理責任に応じて分割する。
- 分割によってモデルの意味が失われないようにする。

## **10.4 命名規則**

KerMLの構文上の制約に適合することを前提に、組織独自の命名規則を定義します。

| 対象          | 推奨方針       | 例                          |
| ----------- | ---------- | -------------------------- |
| Package     | PascalCase | `VehicleModel`             |
| Class       | PascalCase | `Vehicle`                  |
| Structure   | PascalCase | `VehicleStructure`         |
| Feature     | camelCase  | `maximumSpeed`             |
| Function    | camelCase  | `calculateSpeed`           |
| Behavior    | PascalCase | `EngineStart`              |
| Association | PascalCase | `VehicleEngineAssociation` |
| Library     | 意味を表す名称    | `CommonTypes`              |

命名規則は組織全体で統一し、例外を認める場合は理由を記録します。

# **11. KerMLの拡張と独自モデリング言語**

KerMLの非常に重要な用途の一つが、独自のモデリング言語を構築することです。

## **11.1 KerMLを基盤とした言語拡張**

KerMLは、他のモデリング言語を構築する基盤として利用できます。

例えば、

- SysML v2
- 業界固有のシステムモデリング言語
- 組込みシステム向けモデリング言語
- ソフトウェアアーキテクチャモデリング言語
- 製造工程モデリング言語
- 業務プロセスモデリング言語

などです。

## **11.2 独自言語を構築する場合の設計要素**

独自言語を構築する場合は、少なくとも次の項目を設計します。

| 設計項目            | 内容         |
| --------------- | ---------- |
| Scope           | 言語の目的と適用範囲 |
| Abstract Syntax | 言語のメタモデル   |
| Concrete Syntax | テキストなどの記法  |
| Semantics       | モデルの意味     |
| Constraints     | モデルの制約     |
| Libraries       | 共通ライブラリ    |
| Serialization   | モデルの交換形式   |
| Extension Rules | 拡張規則       |
| Conformance     | 規格適合条件     |

特に、独自言語のメタモデルを定義しただけでは、言語として完成したことにはなりません。

構文、意味論、制約、ライブラリ、交換形式まで定義する必要があります。

## **11.3 SysML v2との関係**

独自言語を構築する場合、KerMLを直接拡張する方法と、SysML v2を拡張する方法を比較します。

| 観点     | KerMLを基盤にする | SysML v2を基盤にする |
| ------ | ----------- | -------------- |
| 自由度    | 高い          | システム工学の概念を継承   |
| 言語設計   | 多くを独自に設計    | 既存概念を再利用       |
| 要求管理   | 独自設計が必要     | 既存機能を利用        |
| システム構造 | 独自設計が必要     | 既存機能を利用        |
| 学習コスト  | 高い          | 比較的低い          |
| 適用対象   | 汎用的なドメイン    | システム工学に近い領域    |

**推奨判断：**

- システム工学を中心とするならSysML v2を優先する。
- システム工学とは異なる独自のモデリング言語を構築するならKerMLを検討する。
- 独自の意味論やメタモデルが必要な場合は、KerMLの抽象構文と意味論の拡張方法を検討する。

# **12. モデルの品質管理と検証**

KerMLを実務で利用する場合、モデル品質を継続的に管理する必要があります。

## **12.1 品質管理の観点**

| 品質項目    | 確認内容             |
| ------- | ---------------- |
| 構文品質    | 文法に適合しているか       |
| メタモデル品質 | 抽象構文に適合しているか     |
| 意味論品質   | モデルの意味が正しいか      |
| 完全性     | 必要な要素が定義されているか   |
| 一貫性     | モデル内で矛盾がないか      |
| 追跡可能性   | モデルの根拠を追跡できるか    |
| 再利用性    | 共通モデルを再利用できるか    |
| 保守性     | 変更しやすい構造になっているか  |
| 相互運用性   | 他ツールで利用できるか      |
| 再現性     | 同じ入力から同じ結果を得られるか |

## **12.2 検証の分類**

モデル検証を次のように分類すると管理しやすくなります。

| 検証                         | 内容         |
| -------------------------- | ---------- |
| Syntax Validation          | 構文検証       |
| Name Resolution Validation | 名前解決検証     |
| Type Validation            | 型検証        |
| Relationship Validation    | 関係検証       |
| Constraint Validation      | 制約検証       |
| Semantic Validation        | 意味論検証      |
| Library Validation         | ライブラリ整合性検証 |
| Dependency Validation      | 依存関係検証     |
| Interchange Validation     | モデル交換検証    |
| Requirements Validation    | 要求との適合性確認  |

## **12.3 品質チェックリスト**

以下は実務向けのチェックリストです。

**KerML品質チェック**

0/16

**1. モデルの目的と対象範囲が定義されている**

確認済み

モデルの利用者と利用目的が明確である

確認済み

**2. PackageとNamespaceが適切に設計されている**

確認済み

命名規則が統一されている

確認済み

**3. TypeとFeatureの意味が明確である**

確認済み

Specializationが適切に定義されている

確認済み

**4. Relationshipの意味と方向が明確である**

確認済み

Multiplicityが適切に設定されている

確認済み

**5. 標準ライブラリが適切に利用されている**

確認済み

独自ライブラリと標準ライブラリが分離されている

確認済み

**6. 構文検証が実施されている**

確認済み

意味論と制約の検証が実施されている

確認済み

**7. 依存関係とバージョンが管理されている**

確認済み

モデルの変更履歴が管理されている

確認済み

**8. モデルの交換・再利用が確認されている**

確認済み

成果物が再現可能である

確認済み

リセット

## **12.4 アンチパターン**

次のような利用方法は避けてください。

| アンチパターン                 | 問題          | 改善            |
| ----------------------- | ----------- | ------------- |
| KerMLを図形描画ツールとしてだけ利用する  | 意味論が失われる    | モデルの意味を管理する   |
| SysML v2の構文をKerMLに混在させる | 言語仕様が混乱する   | 言語を区別する       |
| Typeを無計画に定義する           | 分類が不統一になる   | 共通型体系を設計する    |
| Featureを過剰に定義する         | モデルが複雑化する   | 必要な特徴に限定する    |
| 標準ライブラリを独自に複製する         | 保守性が低下する    | 標準ライブラリを参照する  |
| 独自意味論を暗黙的に導入する          | ツール間で解釈が異なる | 意味論を明示する      |
| 巨大なPackageを作る           | 保守性が低下する    | 適切に分割する       |
| 構文検証だけで完成とする            | 意味的な誤りを見逃す  | 複数段階で検証する     |
| ツール固有機能に依存する            | 相互運用性が低下する  | 標準仕様との対応を確認する |

# **13. KerMLと他の標準・技術との関係**

KerML単独ではなく、関連する標準と組み合わせることで、より効果的なモデリング環境を構築できます。

## **13.1 関連技術の体系**

| 標準・技術    | KerMLとの関係                   |
| -------- | --------------------------- |
| SysML v2 | KerMLを拡張するシステムモデリング言語       |
| UML      | 関連するモデリング言語。KerMLの直接の基盤ではない |
| MOF      | KerMLメタモデルを表現するための基盤        |
| XMI      | 抽象構文モデルの交換                  |
| JSON     | モデルデータの交換                   |
| OCL      | 制約表現に関連する技術                 |
| Alf      | アクション表現に関連する技術              |
| OSLC     | エンジニアリングツール間の連携             |
| RDF      | 知識表現・モデル情報の連携に利用可能          |
| Git      | モデルテキストの変更管理                |
| CI/CD    | モデル検証の自動化                   |

## **13.2 SysML v2とISO/IEC/IEEE 15288**

ISO/IEC/IEEE 15288はシステムライフサイクルプロセスに関する標準です。

KerMLはモデリング言語であり、15288はライフサイクルプロセスを規定する標準です。

両者は役割が異なります。

例えば、15288に基づくシステム開発プロセスの中で、SysML v2とKerMLを利用してシステムモデルを構築できます。

## **13.3 ISO/IEC/IEEE 42010との関係**

ISO/IEC/IEEE 42010はアーキテクチャ記述に関する標準です。

KerMLやSysML v2を利用することで、アーキテクチャに関係する情報をモデルとして表現できます。

ただし、KerMLを使っただけで42010への適合が保証されるわけではありません。

アーキテクチャ記述の対象、ステークホルダー、関心事、ビュー、ビューポイントなどの要求を別途満たす必要があります。

## **13.4 ISO/IEC/IEEE 29148との関係**

ISO/IEC/IEEE 29148は要求工学に関する標準です。

SysML v2では要求をモデル化できますが、KerML自体は要求管理のための専用言語ではありません。

推奨する役割分担は次のとおりです。

- 29148：要求工学のプロセスと要求品質
- SysML v2：要求とシステムモデルの表現
- KerML：モデリング言語の基礎

## **13.5 関連標準の全体像**

## **システム開発標準とモデリング技術**

**ライフサイクル・プロセス**

ISO/IEC/IEEE 15288

**要求工学**

ISO/IEC/IEEE 29148

**アーキテクチャ記述**

ISO/IEC/IEEE 42010

**システムモデリング**

SysML v2

**モデリング言語基盤**

KerML

**モデル交換・連携**

MOF / XMI / JSON / Systems Modeling API

この図は各標準の役割を整理したものであり、規格間の正式な依存関係をすべて表すものではありません。

# **14. 導入・学習ロードマップ**

KerMLを使いこなすためには、段階的な学習を推奨します。

## **Phase 1：基礎理解**

**目標：KerMLの目的と位置付けを理解する。**

学習項目：

- KerMLの目的
- OMG標準の構造
- KerMLとSysML v2の違い
- 3つの言語レイヤー
- Concrete Syntax / Abstract Syntax / Semantics

到達目標：

KerMLが何を定義する言語なのか説明できる。

## **Phase 2：基本構文**

**目標：基本的なモデルを記述できる。**

学習項目：

- Package
- Namespace
- Element
- Relationship
- Type
- Classifier
- Feature
- Specialization

到達目標：

簡単な型体系と構造を記述できる。

## **Phase 3：高度なモデリング**

**目標：構造・関係・振る舞いを適切に表現できる。**

学習項目：

- Association
- Connector
- Structure
- Behavior
- Function
- Expression
- Multiplicity
- Metadata

到達目標：

複数のモデル要素から構成されるモデルを構築できる。

## **Phase 4：意味論**

**目標：モデルの意味を理解し、妥当性を検証できる。**

学習項目：

- 数学的意味論
- Semantic Library
- Typeの意味
- Featureの意味
- 制約
- 特殊化と再定義

到達目標：

構文的に正しいだけでなく、意味的にも妥当なモデルを作成できる。

## **Phase 5：実務適用**

**目標：大規模モデルを管理できる。**

学習項目：

- Package設計
- Model Libraries
- Model Interchange
- KPAR
- JSON / XMI
- バージョン管理
- モデル検証
- CI/CD

到達目標：

チームで利用できるモデル管理環境を構築できる。

## **Phase 6：高度な活用**

**目標：KerMLを基盤として独自のモデリング環境を構築できる。**

学習項目：

- MOF
- メタモデル設計
- 独自言語設計
- Semantic Extension
- Model Transformation
- Model Validation
- Systems Modeling API

到達目標：

KerMLを基盤とする独自のモデリング言語やツールを設計できる。

# **15. 実務導入に向けた推奨ガイドライン**

ここまでの調査を踏まえ、KerMLを組織の開発標準に取り入れる場合の推奨方針を整理します。

## **15.1 標準化するべき管理項目**

組織内でKerMLを利用する場合は、以下を標準化することを推奨します。

| 管理領域          | 標準化対象                        |
| ------------- | ---------------------------- |
| Language      | KerMLバージョン、対応構文              |
| Modeling      | モデリング方針、記述ルール                |
| Architecture  | Package、Namespace構成          |
| Naming        | 命名規則                         |
| Type System   | Type、Classifier、Featureの定義方針 |
| Relationships | Relationshipの使用方針            |
| Semantics     | 意味論と制約の管理                    |
| Libraries     | 標準・共通・独自ライブラリ                |
| Validation    | 構文・意味論・品質検証                  |
| Interchange   | KPAR、JSON、XMI                |
| Versioning    | モデル・ライブラリのバージョン管理            |
| Governance    | レビュー、承認、変更管理                 |

## **15.2 推奨する成果物**

KerMLを組織的に利用するなら、次のような成果物を管理するとよいでしょう。

| 成果物                          | 内容           |
| ---------------------------- | ------------ |
| KerML Architecture Guideline | 言語構造とアーキテクチャ |
| KerML Modeling Guideline     | モデリングの記述規則   |
| KerML Naming Guideline       | 命名規則         |
| KerML Semantic Guideline     | 意味論と制約の管理    |
| KerML Library Guideline      | モデルライブラリの管理  |
| KerML Validation Guideline   | 検証方法         |
| KerML Interchange Guideline  | モデル交換方法      |
| KerML Tool Guideline         | ツールの選定・利用方法  |
| KerML Quality Checklist      | 品質確認         |
| KerML Extension Guideline    | 独自言語・拡張の設計   |

## **15.3 特に重要な設計判断**

KerMLを導入する場合、次の判断を最初に行うべきです。

1. KerMLを直接利用するのか、SysML v2を利用するのか。
2. 標準ライブラリをどのように管理するのか。
3. モデルをどの粒度でPackageに分割するのか。
4. モデルの意味論をどのように検証するのか。
5. モデルの交換形式を何に統一するのか。
6. 独自のモデル要素をどこまで許可するのか。
7. ツール依存の機能をどこまで許容するのか。
8. モデル変更のレビューと承認をどう管理するのか。

特に、**KerMLの標準仕様、組織独自のモデリング規約、個別プロジェクトのモデルを明確に分離すること**を推奨します。

# **16. 参考資料・公式情報源**

今回の調査で特に重要な情報源をまとめます。

## **16.1 OMG公式仕様**

**KerML 1.0**

最重要・規範仕様

[KerML 1.0 Specification](https://www.omg.org/spec/KerML/1.0?utm_source=chatgpt.com)[KerML 1.0 PDF](https://www.omg.org/spec/KerML/1.0/PDF?utm_source=chatgpt.com)

**SysML v2.0**

[SysML 2.0 Specification](https://www.omg.org/spec/SysML/2.0?utm_source=chatgpt.com)

KerMLとのメタモデル・意味論上の関係を理解するために必要です。

**Systems Modeling API 1.0**

[Systems Modeling API Specification](https://www.omg.org/spec/SystemsModelingAPI/1.0?utm_source=chatgpt.com)

モデルの外部連携、API、交換を理解するために必要です。

**OMG Specifications Catalog**

[OMG公式標準カタログ](https://www.omg.org/spec?utm_source=chatgpt.com)

正式版と関連規格の確認に利用します。

## **16.2 公式GitHub・実装資料**

**Systems-Modeling / SysML-v2-Release**

[公式リリースリポジトリ](https://github.com/Systems-Modeling/SysML-v2-Release?utm_source=chatgpt.com)

仕様書、BNF、モデルライブラリ、サンプル、エディター導入資料などを参照できます。

**KerML BNF**

[KerML Textual BNF](https://github.com/Systems-Modeling/SysML-v2-Release/blob/master/bnf/KerML-textual-bnf.kebnf?utm_source=chatgpt.com)

**Release一覧**

[公式リリース履歴](https://github.com/Systems-Modeling/SysML-v2-Release/releases?utm_source=chatgpt.com)

## **16.3 参考にする際の注意**

情報源は、以下の優先順位で利用してください。

1. OMG正式版仕様書
2. OMG正式版の機械可読成果物
3. OMG公式のリリース資料
4. 公式リファレンス実装
5. ツールベンダーの技術資料
6. 学術論文・技術解説
7. コミュニティの記事・議論

また、仕様の正式版と、リファレンス実装の最新開発版を区別してください。

特にKerML 1.1などの改訂作業に関する資料を参照する場合は、正式採択済みの仕様と、改訂案・Beta版を混同しないようにします。

# **17. 総合結論**

KerMLを理解するうえで、最も重要なのは次の5点です。

# **01**

**KerMLはモデリング言語の基盤である**

個別のシステムを記述するだけでなく、モデリング言語の構造と意味を定義する役割を持ちます。

# **02**

**3つのレイヤーを理解する**

Root、Core、Kernelの役割と依存関係を理解することが必要です。

# **03**

**構文と意味論を区別する**

モデルが記述できることと、モデルが何を意味するかは別の問題です。

# **04**

**SysML v2との関係を理解する**

システム工学の実務では、KerMLを基盤としてSysML v2を利用することが重要です。

# **05**

**標準ライブラリとモデル交換を活用する**

モデルの再利用、意味の統一、ツール間の相互運用性を実現するために重要です。

私の推奨は、KerMLを単独のモデリング記法として導入するのではなく、**SysML v2を含むモデル駆動型システム開発の共通基盤として位置付けること**です。

特に、今後独自のモデリング言語、モデル管理基盤、モデル検証ツールなどを構築する場合、KerMLのメタモデルと意味論を理解しておくことは大きな価値があります。

# **18. ファイルとして保存する場合の推奨構成**

今回の調査内容を開発標準リポジトリで管理する場合は、次のファイル名を推奨します。

推奨ファイル名

# **kerml-guideline.md**

KerML総合ガイドライン

```
docs/
└── references/
    └── kerml/
        ├── kerml-guideline.md
        ├── kerml-architecture-guideline.md
        ├── kerml-modeling-guideline.md
        ├── kerml-semantic-guideline.md
        ├── kerml-library-guideline.md
        ├── kerml-validation-guideline.md
        ├── kerml-interchange-guideline.md
        └── kerml-quality-checklist.md
```

各ファイルの役割は次のとおりです。

| ファイル                              | 役割                 |
| --------------------------------- | ------------------ |
| `kerml-guideline.md`              | KerMLの総合的な解説と導入方針  |
| `kerml-architecture-guideline.md` | レイヤー、メタモデル、言語構造    |
| `kerml-modeling-guideline.md`     | モデルの作成・記述ルール       |
| `kerml-semantic-guideline.md`     | 意味論、型、制約           |
| `kerml-library-guideline.md`      | 標準・共通ライブラリの管理      |
| `kerml-validation-guideline.md`   | 検証と品質保証            |
| `kerml-interchange-guideline.md`  | KPAR、JSON、XMIによる交換 |
| `kerml-quality-checklist.md`      | 品質確認項目             |

最初は `kerml-guideline.md` に全体像をまとめ、必要に応じて個別ガイドラインに分離する方法が適切です。

**最終的な推奨：** KerML、SysML v2、Systems Modeling APIを一体的に管理し、それぞれの標準仕様と組織独自の実装ルールを分離した構成にすることをお勧めします。