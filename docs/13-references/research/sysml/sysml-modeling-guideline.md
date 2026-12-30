# **SysML（Systems Modeling Language）実践ガイドライン**

SysML（Systems Modeling Language）と関連するシステムズエンジニアリング、MBSE（Model-Based Systems Engineering）、要求工学、アーキテクチャ設計、モデル検証、トレーサビリティなどを体系的に整理し、実際の開発プロジェクトで使いこなすためのガイドラインとしてまとめます。

単なるSysMLの文法解説ではなく、**何を、なぜ、どのようにモデル化し、モデルを要求・設計・実装・検証につなげるか**を中心に構成します。

特に、SysML v1とSysML v2の違い、標準仕様との関係、成果物の構成、実践的なモデリング規約、品質管理までを対象とします。

## **1. SysMLの位置付けと基本概念**

### **1.1 SysMLとは**

SysML は、複雑なシステムを仕様化・分析・設計・検証するための汎用モデリング言語です。

ソフトウェアだけを対象とするUMLとは異なり、次のような複数の要素から構成されるシステムを扱えます。

- ハードウェア
- ソフトウェア
- 電気・電子機器
- 機械・構造物
- ネットワーク・通信
- データ・情報
- 人間・組織
- 運用手順・業務プロセス
- 外部システム・環境

例えば、自動車をSysMLでモデル化する場合、単にソフトウェアのクラス構造を表現するのではありません。

車両全体をシステムとして捉え、エンジン、モーター、バッテリー、制御ECU、センサー、通信ネットワーク、運転者などの関係をモデル化します。

さらに、それぞれについて要求、振る舞い、インターフェース、性能、制約、検証方法を関連付けます。

![PPT - SysML: A Modeling Language for Systems of Systems PowerPoint Presentation - ID:4249543](images/ArLrhuV4489diP2xjp1mMFbF2REcW5h16DumrQxPMhYm-9KiBhFzQrESk6vMW2-NCuJaP6ibAJEuhSHBqkDg9OxvGx69H3KUOBgGrdIdAsWnm2nESL5231IiA0hwY_CzoP4vOfDSN98R1R_5C1CjXaFtI.jpg)

![](images/nwG9F-_TRbbhEok-8UFzlkCr4R2BYUaYev12eAbbuciZIhplFDXCLXJuEhyiePZpywSIWbqnFlKHh1q6_YjCnrm5tq5hzJbmAU5GDIYZE_yC8GRar6izSIJcEJeVOlJocwTHf16i0k5dPc75npLaN8XWRNMn2re8Q281Ge.jpg)
![SysML FAQ: What is a Parametric diagram (PAR)?](images/z0bSywCjDnGhhJSXya49qZcZEeVcinmsAAHZDkg2Kg1A355aSLneLBWHxLfp4OoN1FjwAj6z6RVd3xAl12QCX4iXVjHZOcpQgCu0vJHsHn2RC5LHr8lm8Qe8bJ8s0zynfOREar3hFwoRJ08gDb_P28tgQb_np0jvZonfO0.jpg)


![](images/UR8xhpqOpg4XJO5S3UTsyRdo0kIGiydZKvn0Qyj32R6nv14N79xZTQjiAln5neEvo3KOjCcMcaSxv74rplfZBLMpKjn1vWIAN8nDqmpPSoquR6xPfqKxlJyWQFIj51pbu2VcjwyEA6U9ipt1oh0zqGK9BQ8oR8SWtP4std.jpg)

![](images/GcxvqojblG25hxqOdWUSqXAvGH651LMNg8AFS8yBJ7twZcB1TWDIPkViBfN9XRazfkMtNrCLHyGipBkLZpdTUYirUC0s1es6ZkPR0bG0uh-LmDQ7r4nxjAV4oqe2wwN4DY7LuN5GouYpzsAfb13MkbiRg3LrlqSxN0LC_s.jpg)

![](images/uaHsHLTvMfH6VcPria1VcZbGgi1j9f-zZLmLXgnqy9o5E81pVAUSry0oRKuReJZoknuQ1RQbDfuEzaH0Bvwth95HWHFCDO1y0B2nhbcrmk2ivieZ4brPJq98wKX713SYQ-7DU7s9QtSpN86stYS-PC5BT45Z_EDxWNXLeb.jpg)

![](images/MtFG0FrVvTqT7EMGmEVL6Ops3kMLQE4A25FydwLBnB40Z4T8bfHsqkEJOKLbLLYijtCGj3_EcvCXL-UpXjvoqf-6Cl_K1N_MGUMEGpqLehwJLpfRXGQpErlgQQR0829QIHOlSIKyCtP8JxIpTWKw2zSrUxQzcoI1zMXva8.jpg)

![](images/B9RowP-07I9JVGnD6RLp9eOD-NNOqF4z4ZwiYGeJG3k-NEEJU_K8j1OXwMubVLAmQjF32c0Q3Zee8FtK3cD_LGp7gmdZiYrtxK2CnylgKldE95cnX94WFMTQpmbGiPkEM_ttz-CjHoUAs1xHBzdEVnWc920PnesYIvfSnt.jpg)

![](images/kNW8dUmZWUEmb-un6XEs9BQu-lDhBu4TRNYyLIymhet4hpYqoDlaLV5aIF-Rr5y3-lfiXdnNZ20xIcmecidChBLxjPtg30JUnoFc6aQauszZ7--d6IX7gbG8cc-_W4gzcuM9SyQXAyQ6NfUuUPu3aWwrK46OAjA70oEOd3.jpg)

![](images/og3llRo0iKo1Mo2O9H459U3S2SrUlXi67dVTefL9UIWPGNT8z0CBVN2_0tic9Jt2-60LoiYuflwge0KQJkkhyVNjm3LNdwApTNPtl7w1oiFHhpeT2j2ZR1V2zZTeLIFkvdihvsSME58DnMdcYeaSj1jFtigZ3iMwkgyApj.jpg)

![](images/LkH5h2kAc9rN_ujBcTig_hMFWO9Z-Gg0vci5nZNIN9f7FP17sBqD4hD5AmYR9LivbWIhA0P-P54FcW9QA_ElP1acNAes6hy1_7D24nPuHKeWAsDV-HbLmYKx8aJkCEIHxfJkoqckxKJk7SPZJegQ03-grZ8IZz4BOEZgRb.jpg)

![](images/Lj9JuL1x-mdG2O8JgOl4VxsV7GmcGLq8IxCZgYQkdCBVns7NBffIVCjTg5wWiuhdF5qadAXT3B-7ePJFFATH1XZ5ehFmfURL7DwH76d-O9EMkZ_tEReOtwDtKBoln2tRWRibVQQikYb6fVUf7AXNQtcfLIRwNLD7Xqd6u-.jpg)

![](images/OQhzg8w9WyuOjEeBRgMhDNkCbunfvO_qel4rUj44ojOESJwI3dwpP-t10wAoOeAJeG9QUpDoMFHBfnz0-wgNRg_GjFy-sDi3d2s4o_Gw8cx5jRbHsH7d3I447cCdxaIRjlN7I1JUyS9REpe1KvNS5fj46EkfBgvEiFrzfD.jpg)

![](images/0BLzTPXKv-DdX4D_jsXIpZ8UE7RpLCHMDlsQBl2heW3fke7kt2qfDB0Bf7yA6DaqrYHVrLXHd-Uj86yoMy5pksSKiOeyr-JHQQTbSyALNDLRSTf4edAV1aqq4PbAmG26rNO1GCsCWqthljCFkRIYRYucmzi9GZbq_j0IR2.jpg)

![](images/r82JRwqakIqiRUA671njDFfXXr-9fJThUgCAruUIZqUxnLNxa9QCyDjnVExGTfWpMeJTuCSYO-5CeiwNWmJBAmd4I4Lfna7FOKnGFwbJgsrf58_Jrx4YFS6iEkKQJNZX61gcCIT-nrccbJZ7ZDMPidpmJ8FCY36AldNF57.jpg)

![](images/axhPvwHqE89Ax3d3GD3d_JJlKRXYH7wNbNA_PTOc9daOzcGJ06N1qLXMBs6FMrgrGVsveXybJUtr682mlRGuRsPd_fo4F7wf1rJk8sV8M9yb-6_RWqs4k59BZfyyNDIlYRjLulhlOGLRkjnxpe0kZLyA1ydiIAA3BwqaJf.jpg)

![](images/lyNvlwbW70Lo0ZPTSB9AR2xp4_XHca5SUeaTUSquB0QSi1T9PVk91YMhYd268e3Qhv5_wAT0zgT29N_wF_L8WTvNEAmOWFD9o7iedonBHazzX9378cnfhYtQRPFqY8O55-e72dkgv0jguODjc6jVs5nf_QQ9CcPUlaEVyw.jpg)

### **1.2 SysMLとMBSEの関係**

ここは非常に重要です。

**SysMLとMBSEは同じものではありません。**

| 用語               | 意味                              | 役割                      |
| ---------------- | ------------------------------- | ----------------------- |
| SE               | Systems Engineering             | システムを実現するための工学・活動全体     |
| MBSE             | Model-Based Systems Engineering | モデルを中心に進めるシステムズエンジニアリング |
| SysML            | Systems Modeling Language       | システムを表現するための標準モデリング言語   |
| MBSE Methodology | MBSE方法論                         | モデルを作成・利用する手順や考え方       |
| Modeling Tool    | モデリングツール                        | モデルを作成・管理・分析するソフトウェア    |
| Model Repository | モデルリポジトリ                        | モデルとその履歴・関連情報を管理する仕組み   |

関係を整理すると次のようになります。

**Systems Engineering（SE）**

システムライフサイクル全体

**MBSE**

モデルを中心とするシステム開発アプローチ

**SysML**

モデルの表現言語

**方法論・規約**

モデルの作り方・使い方

**モデルリポジトリ・ツール・分析環境**

作成・管理・検証・シミュレーション・連携

したがって、SysMLの文法を覚えるだけではMBSEを実践できません。

実務では、次の4つをセットで整備する必要があります。

1. モデリング言語：SysML
2. モデリング方法論：MBSEの進め方
3. モデリング規約：命名、粒度、構造、品質基準
4. モデル管理基盤：リポジトリ、バージョン管理、変更管理、ツール連携

### **1.3 SysMLのバージョン**

2026年12月時点で、SysMLを理解する際には、v1系とv2系を明確に区別する必要があります。

**SysML v1**

従来仕様

- UML 2のプロファイルとして定義
- 主にグラフィカルな図を使用
- 既存のMBSEプロジェクトで広く利用
- 最新の正式版は1.7

**SysML v2**

次世代正式仕様

- KerMLを基盤とするメタモデル
- テキスト記法とグラフィカル記法を提供
- モデルの意味や関係をより明確に表現
- 標準APIによるツール連携・自動化を重視
- 要求、構造、振る舞い、解析、検証を統合

OMGは2025年にSysML v2.0の正式採択を発表し、2026年3月には仕様文書の更新版を公開しています。SysML v1も当面は利用が続くとされています。

[image](https://www.google.com/s2/favicons?domain=https://www.omg.org\&sz=32)

Object Management Group+3



また、国際標準としてはISO/IEC 19514:2017が存在し、ISOは2025年のレビューで引き続き有効であると確認しています。これはSysML v1系の標準化に関係する規格であり、SysML v2のOMG仕様と混同しないことが重要です。

[image](https://www.google.com/s2/favicons?domain=https://www.iso.org\&sz=32)

ISO+1



**推奨方針：** 新規の標準化ではSysML v2を主軸に検討し、既存資産との互換性、ツール対応、組織の習熟度を考慮してv1との共存・移行方針を決めます。

## **2. 関連する標準・規格・方法論**

SysML単独では、システム開発のすべてを規定できません。

要求定義、ライフサイクル、アーキテクチャ記述、ソフトウェア開発、品質、検証などの標準と組み合わせて使用します。

### **2.1 中核となる標準**

| 標準・規格              | 主な対象             | SysMLとの関係       |
| ------------------ | ---------------- | --------------- |
| ISO/IEC/IEEE 15288 | システムライフサイクルプロセス  | MBSEのプロセス基盤     |
| ISO/IEC/IEEE 29148 | 要求工学             | 要求の定義・管理・検証     |
| ISO/IEC/IEEE 42010 | アーキテクチャ記述        | アーキテクチャの視点・ビュー  |
| ISO/IEC 19514      | SysML            | SysML v1の国際標準   |
| OMG SysML 2.0      | システムモデリング言語      | 次世代モデリング言語      |
| OMG KerML 1.0      | カーネルモデリング言語      | SysML v2の意味論的基盤 |
| OMG UML            | ソフトウェアモデリング      | SysMLとの概念的な関連   |
| ISO/IEC/IEEE 12207 | ソフトウェアライフサイクル    | システム内のソフトウェア開発  |
| ISO/IEC/IEEE 15289 | ライフサイクル情報項目      | モデル以外の文書・情報成果物  |
| ISO/IEC 25010      | システム・ソフトウェア品質モデル | 品質要求・評価特性       |

### **2.2 関連する方法論・知識体系**

| 方法論・体系                                   | 役割                   |
| ---------------------------------------- | -------------------- |
| INCOSE Systems Engineering Handbook      | システムズエンジニアリングの実践知識   |
| SEBoK                                    | システムズエンジニアリング知識体系    |
| OMG Unified Architecture Framework (UAF) | エンタープライズ・システムアーキテクチャ |
| Arcadia Method                           | MBSEの実践方法論           |
| NASA Systems Engineering Handbook        | システム開発・検証・管理の実践      |
| DoDAF                                    | 防衛分野のアーキテクチャフレームワーク  |
| TOGAF                                    | エンタープライズアーキテクチャ      |

これらは競合するものではなく、目的や適用範囲に応じて組み合わせます。

### **2.3 各標準の役割分担**

実際の開発標準では、次のように役割を分けることを推奨します。

**ISO/IEC/IEEE 15288**

プロセス基準

システム開発のライフサイクルとプロセスを定義する。

**ISO/IEC/IEEE 29148**

要求基準

要求の作成、分析、検証、管理を定義する。

**ISO/IEC/IEEE 42010**

アーキテクチャ基準

ステークホルダー、関心事、視点、ビューなどの構成を定義する。

**OMG SysML**

モデリング言語

要求・構造・振る舞い・制約・解析・検証をモデルとして表現する。

**ISO/IEC/IEEE 12207・15289**

ソフトウェア・情報成果物基準

ソフトウェアライフサイクルやライフサイクル情報成果物を扱う。

15288は特定のモデリング言語や方法論を強制するものではありません。したがって、15288のプロセスにSysMLを適用するという関係になります。

[image](https://www.google.com/s2/favicons?domain=https://www.iso.org\&sz=32)

System life cycle processes+3



29148は要求工学のプロセス・情報成果物を、SysMLはそれらを含むシステムモデルの表現を担います。要求をすべて図に置き換える必要はありません。

[image](https://www.google.com/s2/favicons?domain=https://standards.ieee.org\&sz=32)

IEEE Standards Association+2



## **3. SysMLで表現するモデルの全体像**

SysMLを使いこなすには、個々の図の意味だけでなく、どのような情報をモデルとして管理するかを理解する必要があります。

### **3.1 モデル化の対象**

SysMLのモデルは、大きく次の領域に分けられます。

| 領域           | モデル化する情報  | 主な目的           |
| ------------ | --------- | -------------- |
| Requirements | 要求        | 何を実現すべきか       |
| Stakeholders | ステークホルダー  | 誰の関心事を満たすか     |
| Use Cases    | ユースケース    | システムが提供する機能    |
| Structure    | システム構造    | 何で構成されるか       |
| Interface    | インターフェース  | 何と何が接続するか      |
| Behavior     | 振る舞い      | どのように動作するか     |
| State        | 状態        | どのような状態を持つか    |
| Allocation   | 割り当て      | 何をどこが担当するか     |
| Parametric   | パラメトリック制約 | 数値・物理的な関係      |
| Analysis     | 解析        | 設計の妥当性を分析する    |
| Verification | 検証        | 要求を満たすことを確認する  |
| Views        | ビュー       | 関心事に応じて情報を提示する |

SysML v2では、これらの領域が図の種類に依存せず、共通のモデル要素と関係として扱われます。

[image](https://www.google.com/s2/favicons?domain=https://www.omg.org\&sz=32)

omg.org+1



### **3.2 モデルと図の違い**

これはSysMLを使う際に特に重要な考え方です。

- Model：システムに関する情報・要素・関係の集合
- Diagram：モデルの情報を特定の観点から可視化したもの
- View：特定の関心事に対して選択・整理されたモデル情報の提示
- Viewpoint：ビューを構成するための規則・仕様

つまり、図そのものがモデルではありません。

同じモデルから、要求の観点、構造の観点、振る舞いの観点、検証の観点など、複数の図やビューを生成できます。

![PPT - Viewpoints and Views in SysML PowerPoint Presentation, free download - ID:9321170](images/YkDlmHoc399MACbH3_C3MvLHftsxQPeA0SEKjsWZKxV5ri_UEYLKDWNve3m8Fth2sRyCPNMILvCZpdcveFYZfaov8Yqyd0Z_vkV6ByGjpedr2teYEaD66WoyndpY3kN2nQp2YvOBod1Nwu5d5rRQbtPx7xwVxMU-cEYF8X.jpg)

![](images/dzCmFOA8zLxs-lxAawom7lc9uWpt124HMfs1Owf2mxUNxGLKS3_TffgE6AoK13YVg5EjHp96wD6Dp297bipRqmhylNRwMURBx7xuVFzlg-K7y_RWSsIHZP5X4b8orVc9fWttPXYH2vMeoH-TQ6pVCuSuybLv_EqpSaf9xP.jpg)

![System Engineering for the Vera Rubin Observatory — Large Synoptic Survey Telescope | by Francia Riesco | Medium](images/9bF4PU9YdbCpwwCc232_NuQhmNcOFSu0YfuGN6qVhna7eWWOPuo-yq5jC1mqkXN56UyoOkdHBYOYr-wyRU4AUNsJg2rWQs2KJJtBI4jBVqLzAwuAuOiEhUomgJnNUMGIbIt1P5xdRNbhorIMnFn4KCZGriJTBuabZDzSiQ.jpg)

![4](images/SRI7s9WmxizjFwBGo9Z9VZ6chR_o4vfhfqTFSVAsgFp0H8jOYaRLSvt-vE1dOEsT542ETWEX4XejAmOj1zmgkjGjBd7FP98szJZLuAOEMo939wLYFEyWxfUdUqa1zWeeEAbDsV4KUSgPz2Oedv2WALc2S7u_wa1F5V3rcs.jpg)

![5](images/nHSsvX2lUm_LCt9QfcP-8EwGQWvISeXpb2IsjsrAkvXOsenY0sYeZXUhlil3Opua2tS_ISX2ruXe0M-tWuGfUdie9FEFaJyxuswhbloHXFudbOEmgoLISKoOU_PuPZpgbtckWmzBTZgse9wdV5gwSe-mvsnk3H4G7mRHLi.jpg)

![6](images/hQbyp-vsAxmRJvdY_juOqvzFy0by2qHcwn1n8JJlOGPrkM_2xdU8izdBsyGFtzqqi0Iw8uNV5to-deoiWUFwmXzVa3ex5Cq6NkUs9ihet590kk_XFMGhGcSioRb3if5WTSSBcJt_9mRTCezDvK6qGG55Wr1kKHUoaJWc4u.jpg)

![7](images/tljpStbacugui4DdU-ssNwEMm3juxROe4ur4XRgGKrrKANRVnJpHms5u9swBe1jcG5OR66kLar27gKQ9fU5jT7JPqyGzVI42pz0ZtB6TxB-3xYPXEKoTIPih0OSZSE8ozl7gQJaib3IymUFsmBoNGzF14Fjr9lKXjkeP1M.jpg)

![8](images/uYVVloQ7gd-MqC9QtpqVI_ccKHkK2ZS49RfSFGGGxeRMD2NHHhYX4JqCAhKJDGwTZk1wlUhpH1xRHc3-H1OGMIGAMqJcA51jWDgPz2R032l702rrE3X64dUpqoeTcKs8_sCUbVcfuAXCZLNmFlTcCwAsLcL6w1rdTPaN6y.jpg)

![9](images/xbBsTr2VfcBhVMg2qfzxPfgEoP1jexQdj-GUKBdqcvKRPogR0o5RpqwA5Gar5S1O2Bg3FNSdQIZll9pqNGAqH99L_af2xJ12p3SxTCTFM40cwyvdNzkmF4c4_7tqhLrQDsRk8NHFQTBDDNhvYk993hFt6NWjWpP_aZ7yZt.jpg)

![10](images/itv1et3C9EG2JaatlGrvrMba0lZM6Ch5xZgX28w6vA64ay4mLKeJfRGhTwvev6wSN7XPZILfYA-R03OMt4QYni4DYXa2ywenc3W7eC11dKjWVWVizuGznLBbEhmdaUrF3cKwBgNA-qJyd8Dei59M4HYI1s57G6Kx29gZLj.jpg)

![11](images/R7wevs7FV8k3231uFsxdwgl6vQN00OgNvCyH96UVrk4gZklnS1SwapIuZDzPQks0GxgW8EqmkENhJ6L2KAEbw66eT2SeK4tiqNX6gkXP-4aTN7a6oJMzxBGTlaUttHs2dve_un5hPkoyIHOieZ-E6fvkEXiYGmVs17HCwq.jpg)

![12](images/XZNCJXSoHAVNJg8-PFlNFDhBWmJsv6Svfon5hDf5HJF1McKQhVywlRwXN9OEaLEMYtXnzFLQf_-d_Q9ITmukODYZNKQl38UiI6372SDB7pUChp53R4PUOlfVShxPGlJBSUuQFH9ZaTILc_YU32kCCxJl5G6AvJZnwBrG__.jpg)

![13](images/_UO-rcemP6iEaivI6HffBNGAjxF9JjW2f-_oB9hfSeIFHCBGX_NBGBYcATXguiAl3pgdeoU9_WxRbBEhpTIAlLQuKhjDlvviIEtKIQ3hWE_uKy-XdyAqe7pNraNOXaWIAO1q4WzSAvZNwckgltAO3lcRc4Ek7abWOx8JxL.jpg)

![14](images/M5MjSPUZW3tP214bGQvAACvmL1esR80MAxHhryoLzj4MPL7iL_kpfpTAKNl5q2JeXYBqadEUnldawTmqarQ_lLMJAw_aEmTX8BoKb7IgJrBT_kSsWhu0Fop0_7j4KzHK0ZA3YQdPr3p0NsvBOU47XLJBANzBIcOp13GMZT.jpg)

![15](images/creBMcbxhGp1VbYf8Clnkg3ZiuS2SxsmOWD1cP4hrJg1-Qwif0L99VZSlnuQDxd7hhTfFlRIZWLotoWS0k9vd9jB5QFIIc1CbpoI17eAFNAgxyVUV2-DOh_j7bDKvATuWLsMD0Jas_Lgw6fsVQR-mkiOmHtVUH6RepZr_V.jpg)

**推奨ルール：モデルを正本とし、図はモデルを理解・伝達するためのビューとして管理する。**

## **4. SysML v1の図体系**

既存のSysML資産を理解するため、v1の図体系も把握しておく必要があります。

SysML v1には、9種類の標準図があります。

### **4.1 Requirements Diagram（要求図）**

![Requirement Diagram - SysML Plugin 19.0 LTR - No Magic Product Documentation](images/UdF4rwP0mgz5efi4llV-GPWJqhp2I4r2YtBno-qhbXIYLG_pj60O2k1l2Gns921ai0_ZvchZNeCu5da7X0AA5EDAq4-oGGfDqa_gOJ-3A3UHwfPl5DnRUzxteJmwmXoY75yaBvAGtqr2OnrANLz_cmnl-RkVL-FBz0I6qu.jpg)

[docs.nomagic.com](https://docs.nomagic.com/spaces/SYSMLP190/pages/30375790/Requirement%2BDiagram?utm_source=chatgpt.com)

要求と他のモデル要素との関係を表現します。

主な要素・関係：

- Requirement
- Derive Requirement
- Satisfy
- Verify
- Refine
- Trace
- Copy

利用目的：

- 要求間の派生関係
- 要求と設計要素の対応
- 要求と検証ケースの対応
- 要求のトレーサビリティ

注意点：

要求図を作成しただけでは要求の品質は保証されません。要求本文、属性、検証基準、根拠などは別途管理します。

### **4.2 Use Case Diagram（ユースケース図）**

![SysML: Identify User Requirements with Use Case Diagrams](images/Y2toOmD0HY2Mv7IzrDIShXO1WLTnvNVWifn6de1-pyBnNesVnO_Uh0ymntpUbMUMILz2Qb_TTkG6cTEMp4CjVgcBrcK6SS4ZKxD82NYu8JZo4uJNUc7VtpddjxRbGmo7tvIEvBgi3yhikSaxiQBrUcYHwjlN2X8E-KAIee.jpg)

[visual-paradigm.com](https://www.visual-paradigm.com/cn/guide/sysml/identify-user-?utm_source=chatgpt.com)

システムと外部アクターの関係、システムが提供するサービスを表現します。

主な要素：

- Actor
- Use Case
- Subject
- Association
- Include
- Extend
- Generalization

利用目的：

- システムの責務・境界の定義
- 外部システムとの関係
- 利用者の目的の整理
- 機能要求の導出

### **4.3 Block Definition Diagram（BDD：ブロック定義図）**

![Defining Blocks in Block Definition Diagram - SysML Plugin 19.0 LTR SP4 - No Magic Product Documentation](images/SVPxuxt5iFPHtJpx1JdT79LmJluohd39P3z3xgeKfDAQv-3DFa7XHGOzl7MVJnU1BKgdao3sj9RMTON6s3yPupJGqgwcFumwwGji9lI-XWPkjZXBshoJ3yon70td2vDfbT4mESwqDKrka_MdOTUIs7GKy9JjwQdmbOd14y.jpg)

[docs.nomagic.com](https://docs.nomagic.com/spaces/SYSMLP190SP4/pages/55848863/Defining%2BBlocks%2Bin%2BBlock%2BDefinition%2BDiagram?utm_source=chatgpt.com)

システムを構成する要素の種類と、要素間の構造的な関係を定義します。

主な要素：

- Block
- Value Type
- Interface Block
- Constraint Block
- Association
- Composition
- Generalization
- Dependency

利用目的：

- システムの構成要素の定義
- サブシステムの階層化
- 要素間の関係
- データ型や制約の定義

### **4.4 Internal Block Diagram（IBD：内部ブロック図）**

![PPT - SysML: A Modeling Language for Systems of Systems PowerPoint Presentation - ID:4249543](images/wPLm0ii85tB60VWtgbqtubLn4GF6LMX4cNkq4DGtOaADTxSOs2TMuRg8tl8oOC0p4EGH8W7b1CXbvwtc1KOV0aB1BEP8vZAPCAwBn73lZSUz18BHyMdJ6GWWB2J7n7fog-zOH4UGGW_EqkbIEWoLk2kOn-Ps_CKwarkVqQ.jpg)

[slideserve.com](https://www.slideserve.com/daire/sysml-a-modeling-language-for-systems-of-systems?utm_source=chatgpt.com)

ブロック内部の構成、接続、情報や物理的な流れを表現します。

主な要素：

- Part Property
- Port
- Connector
- Item Flow
- Flow Property
- Proxy Port
- Full Port

利用目的：

- サブシステム間の接続
- データ・信号の流れ
- 電力・流体などの流れ
- インターフェース設計

BDDとIBDの違いは重要です。

| BDD      | IBD         |
| -------- | ----------- |
| 要素の種類と定義 | 内部の構成と接続    |
| 何で構成されるか | どのようにつながるか  |
| 型・分類・階層  | 部品・ポート・コネクタ |

### **4.5 Activity Diagram（アクティビティ図）**

![Articles](images/0abl7yQp-pERD9OZ_q8Yg4Cv2mnsWCUF_33P_GMSKL_okH7x10Vmu0EHIa8l0Q1Cu5h8sMgV1eCovM_oA9Ia8cdcfg5XLJ6mvxXXAQ01OU9Uqvy6hCoJbj1ZVOKW_APUkYYX3PvFjWRdFL_VCtQbw0v6v_Z_pH-dXn_X9l.jpg)

[help.bizzdesign.com](https://help.bizzdesign.com/articles/?utm_source=chatgpt.com)

処理の流れ、制御の順序、データの受け渡しを表現します。

主な要素：

- Action
- Control Flow
- Object Flow
- Decision
- Merge
- Fork
- Join
- Activity Partition

利用目的：

- システム処理
- 業務フロー
- データ処理
- システム間の連携処理
- 機能の詳細化

### **4.6 Sequence Diagram（シーケンス図）**

![Tom Sawyer SysML v2 Viewer 1.3 | Tom Sawyer Software News](images/CfhPfZxqn6h7AduAne6oDS_zqLsR09w56tDGw_sEiSU_GUroCH7sfYkwGbc5LMayYcMIRyJtMI3Sww5EYaVlFewBG1b8UNR5LCngcurI7XXENXO7QEByvUljv1wVnIjX4nsy3_sDFmpEZJKoGAcZ_QOeivcWh7FQm8BUJw.jpg)

[tomsawyer.com](https://www.tomsawyer.com/news/sysml-v2-viewer-1-3-enhances-spec-coverage-clarity-performance?utm_source=chatgpt.com)

時間の経過に伴う要素間のメッセージや相互作用を表現します。

主な要素：

- Lifeline
- Message
- Execution Specification
- Combined Fragment
- Alternative
- Loop
- Parallel

利用目的：

- システム間通信
- コンポーネント間連携
- APIの呼び出し
- 処理シーケンス
- 異常系・例外系の振る舞い

### **4.7 State Machine Diagram（ステートマシン図）**

![SysML StateMachine Diagram | Enterprise Architect User Guide](images/IIzXRwQhUOvfBhBf_JjRcqsa4x0pFc1YfQPUnTQvTLYC_WWUCm81sDyTQKoEXzkd7184tbbZqsML3MT9q3GKNDR1nIVnyGW5Pf3aZ6bcgIO9XTtGXn8-0F-liplEHG392XCjy-u1_H33amn4gbHxyZoegBMUTAcQUyS-8D.jpg)

[sparxsystems.com](https://sparxsystems.com/enterprise_architect_user_guide/15.1/model_domains/sysml_statemachine_diagram.html?utm_source=chatgpt.com)

システムや構成要素が持つ状態と、その状態遷移を表現します。

主な要素：

- State
- Transition
- Trigger
- Guard
- Effect
- Initial
- Final
- Composite State

利用目的：

- 機器の状態管理
- 業務状態
- ライフサイクル
- 制御ロジック
- 異常状態・復旧処理

### **4.8 Parametric Diagram（パラメトリック図）**

![SysML: Expressing Model Element Constraints with Parametric Diagrams](images/GYOVdY4WP_rkK-rJ017Tmooe-XblgdrsAL4d2mICznj_8JRiNqVmKKEEwtQpQ7QvL7Sm9Vsrp5QLBWfzsnkJLx9bk3rm0AmpvfIIVmrpaJ_N9dwDgWmMbAnw5-qKtyESk80Tf-zsGPWbdhKmOu-i_x-Xjppn4MTo51KT4r.jpg)

[visual-paradigm.com](https://www.visual-paradigm.com/guide/sysml/express-model-constraints-with-parametric-diagram/1000?utm_source=chatgpt.com)

数値的・数学的な制約や、システムの物理的な関係を表現します。

主な要素：

- Constraint Block
- Constraint Property
- Value Property
- Binding Connector
- Constraint Parameter

利用目的：

- 性能計算
- 質量・寸法の計算
- エネルギー収支
- 信頼性・コスト計算
- 物理的な設計制約

### **4.9 Package Diagram（パッケージ図）**

![SysML Package Diagram - SysML Plugin 19.0 LTR - No Magic Product Documentation](images/XlwGAlnIBxfOph5nfYgAFn5-by7lDhkcNvYx1U-qbbN7W1lUvtTXe6TOfulPqXiBKYIJrTTTsXDcBISFp2Suz05G6yp1qxFJ_57ltP0dMszGY8D5Krsq_BR-lVMnNU4UV0lqUqyaQ3NpbUMZJpC_UN39fsLIcnNj59UUUO.jpg)

[docs.nomagic.com](https://docs.nomagic.com/spaces/SYSMLP190/pages/30375782/SysML%2BPackage%2BDiagram?utm_source=chatgpt.com)

モデル要素を論理的な単位に分類し、モデル全体の構成を管理します。

主な要素：

- Package
- Model
- Package Import
- Package Merge
- Dependency

利用目的：

- モデルの分割
- サブシステム別の管理
- モデル間の依存関係
- 再利用可能なモデルライブラリ

### **4.10 9種類の図の使い分け**

| 図             | 主な問い              |
| ------------- | ----------------- |
| Requirements  | 何を満たす必要があるか       |
| Use Case      | 誰が何を実現するか         |
| BDD           | どのような種類の要素で構成されるか |
| IBD           | 要素がどのように接続されるか    |
| Activity      | どのような処理を行うか       |
| Sequence      | いつ、誰と、どのように通信するか  |
| State Machine | どのような状態と遷移を持つか    |
| Parametric    | どのような数値的制約があるか    |
| Package       | モデルをどのように整理するか    |

重要なのは、すべての図を機械的に作ることではありません。

システムの複雑さ、ステークホルダーの関心事、検証上の必要性に応じて必要な図を選択します。

## **5. SysML v2の構造と主要な概念**

SysML v2は、単にv1の図を新しくしたものではありません。モデルの意味構造、記述方法、再利用性、ツール連携の仕組みを大きく再設計したものです。

### **5.1 KerMLとSysMLの関係**

KerML（Kernel Modeling Language）は、SysML v2の基盤となるモデリング言語です。

概念的には次の階層になります。

**Domain-Specific Modeling Languages**

自動車、航空宇宙、医療、情報システムなど

**SysML v2**

システムズエンジニアリング向けのモデリング言語

**KerML**

型、特徴、関係、制約などの基盤的な意味構造

KerMLはモデリングの共通基盤を提供し、SysMLはその上にシステム工学に必要な概念を追加します。

この構造によって、業界固有のモデリング言語や組織固有の拡張を構築しやすくなっています。

[image](https://www.google.com/s2/favicons?domain=https://www.omg.org\&sz=32)

omg.org+2



### **5.2 SysML v2の主要なモデル要素**

v2では、モデル要素を次のような概念で整理します。

| 概念                | 意味           | 主な用途       |
| ----------------- | ------------ | ---------- |
| Package           | モデルの論理的なまとまり | モデル分割      |
| Definition        | 要素の型・定義      | 再利用可能な定義   |
| Usage             | 定義された要素の使用   | 実際のシステム構成  |
| Part              | システムを構成する要素  | システム構造     |
| Attribute         | 属性・値         | 性質・パラメータ   |
| Item              | 流通・受け渡しされるもの | データ・物理量    |
| Port              | 接続点          | インターフェース   |
| Connection        | 要素間の接続       | 構造的接続      |
| Interface         | 相互作用の仕様      | インターフェース契約 |
| Action            | 実行される処理      | 振る舞い       |
| State             | 状態           | 状態管理       |
| Requirement       | 要求           | 要求管理       |
| Constraint        | 制約           | 数学的・論理的条件  |
| Allocation        | 責務の割り当て      | 機能と構造の対応   |
| Analysis Case     | 解析ケース        | 設計分析       |
| Verification Case | 検証ケース        | 要求充足の確認    |
| Viewpoint         | ビューポイント      | 関心事・表示要件   |
| View              | ビュー          | モデル情報の提示   |

ここで重要なのがDefinitionとUsageの区別です。

例えば、モーターという部品の型を定義することと、実際の車両にモーターを配置することは別の意味を持ちます。

- Motor：モーターの型・定義
- motor1：車両に配置されたモーターの使用要素

この区別を利用すると、部品の標準定義と個々のシステム構成を分離できます。

### **5.3 SysML v2のモデル化領域**

| モデル化領域   | 主な概念                            | 対応する設計活動   |
| -------- | ------------------------------- | ---------- |
| 基本モデル    | Element、Relationship、Type       | モデルの基盤     |
| 要求       | Requirement、Concern、Stakeholder | 要求工学       |
| 構造       | Part、Item、Port、Connection       | システム構成設計   |
| 振る舞い     | Action、Flow、State、Transition    | 機能・動作設計    |
| インターフェース | Interface、Port、Connection       | インターフェース設計 |
| 割り当て     | Allocation                      | 責務・機能配置    |
| 制約       | Constraint、Calculation          | 制約設計       |
| 解析       | Analysis Case                   | 技術評価       |
| 検証       | Verification Case               | 要求検証       |
| ビュー      | Viewpoint、View                  | 情報提示       |

SysML v2では、構造、振る舞い、要求、解析、検証を横断して一貫性を管理できることが重要な特徴です。

[image](https://www.google.com/s2/favicons?domain=https://www.omg.org\&sz=32)

omg.org+2



### **5.4 テキスト記法とグラフィカル記法**

SysML v2では、同じモデルをテキストと図の両方で表現できます。

**Textual Notation**

![SysML v2 Studio - AI-Powered Systems Engineering](images/JUm6b-wBjlAqZDQRGalP5-D_xaFJ_3PbSTmglWSl6mnGXyE1P3VvdjMBDJyf0ePCifEMacZJMX3uIFK3c8V1i9hZOD2Qv4TW7lp0RDZLF-oyPwaA7aW05E0N_8caUB0YrdIHLn4hof6T4YJXlfpHaE3XBQNGsohVZ9ksSr.jpg)

モデルの記述、差分管理、レビュー、コードベースの開発に適する。

**Graphical Notation**

![3DSwym Communities | Dassault Systèmes®](images/Z0rpvfNyQ9Nu9SAxC05fkgnjwLV6XU_Obmj1AYS3W7BkcSzTLF26UdIi2n0eMIRd92yqtGqvQs5A809cqvoxsSLVabfIvNL5ayWCF7WmKKHxbPoLvGK27sIqyP6ksB0Z-JvQBb2lMf2gqXzzMGKr12e7Yy682VDACHXZYo.jpg)

構造の理解、設計レビュー、関係の可視化に適する。

この特徴は、Gitなどのバージョン管理や、モデルの自動生成・静的検査・AIによる支援と組み合わせるうえで有用です。

ただし、テキストファイルをGitで管理できることと、モデル全体を意味的に正しくマージできることは別です。変更競合、要素ID、モデル依存関係、ツールのシリアライズ方式を考慮する必要があります。

### **5.5 Systems Modeling API**

SysML v2では、標準のSystems Modeling API and Servicesが定義されています。

主な目的は次のとおりです。

- モデル要素の検索
- モデル要素の取得
- モデルのナビゲーション
- モデルの更新
- モデル間の相互運用
- 他のエンジニアリングツールとの連携

標準仕様にはREST/HTTPとOSLCに関係するプラットフォーム固有の定義も含まれています。

[image](https://www.google.com/s2/favicons?domain=https://www.omg.org\&sz=32)

omg.org+1



これは、SysMLモデルを単独のモデリングツール内に閉じ込めず、開発基盤全体に統合するための重要な仕組みです。

## **6. SysMLと関連技術の使い分け**

SysMLを導入すると、UML、BPMN、ER図、DFD、アーキテクチャ図などとの役割分担が問題になります。

すべてをSysMLに置き換える必要はありません。

### **6.1 SysMLとUML**

UML は、主にソフトウェアの構造や振る舞いを表現するためのモデリング言語です。

| 観点        | SysML     | UML                 |
| --------- | --------- | ------------------- |
| 主対象       | システム全体    | ソフトウェア中心            |
| ハードウェア    | 対応        | 標準の中心的対象ではない        |
| ソフトウェア    | 対応        | 得意分野                |
| 要求        | 専用のモデル概念  | SysMLほどの標準的な要求表現はない |
| 物理的制約     | パラメトリック表現 | 標準的な中心機能ではない        |
| システム構造    | 得意        | クラス・コンポーネント等で表現     |
| API・クラス設計 | 表現可能      | 得意                  |

推奨：

- システム全体の要求・構造・振る舞い：SysML
- ソフトウェア内部の詳細設計：UMLまたはプログラミング言語
- 両者の境界：インターフェースとトレーサビリティで接続

### **6.2 SysMLとBPMN**

BPMN は業務プロセスを表現する標準です。

| 観点            | SysML   | BPMN |
| ------------- | ------- | ---- |
| システム機能        | 得意      | 限定的  |
| システム構造        | 得意      | 対象外  |
| 業務プロセス        | 表現可能    | 得意   |
| 組織・役割         | 表現可能    | 得意   |
| 業務イベント        | 表現可能    | 得意   |
| 実行可能な業務ワークフロー | 主目的ではない | 対応   |

業務プロセスを詳しく表現する必要があればBPMNを使い、システムとの関係をSysML側で管理します。

### **6.3 SysMLとER図・データモデル**

ER Model は、データの構造や関連を表現するものです。

- SysML：システム要素、データの流れ、インターフェース、データを扱う機能
- ER図：エンティティ、属性、主キー、外部キー、データ間の関係
- データベース定義：テーブル、制約、インデックス、物理構造

システムのデータアーキテクチャをSysMLで表現し、詳細な論理・物理データモデルをER図やデータベース設計資産で管理する構成が有効です。

### **6.4 SysMLとその他の技術**

| 技術          | 主な用途               | SysMLとの関係     |
| ----------- | ------------------ | ------------- |
| ArchiMate   | エンタープライズアーキテクチャ    | 組織・業務・ITの連携   |
| UAF         | 統合アーキテクチャ          | 防衛・大規模システム    |
| C4 Model    | ソフトウェア構造の可視化       | ソフトウェアアーキテクチャ |
| DFD         | データフロー             | 情報の流れの詳細化     |
| Statecharts | 状態遷移               | 状態モデルの詳細化     |
| Modelica    | 物理・動的システムのシミュレーション | 解析モデルとの連携     |
| FMI / FMU   | シミュレーションモデル連携      | モデル交換・連成解析    |
| CAD         | 機械・構造設計            | 物理構造との連携      |
| PLM         | 製品ライフサイクル管理        | 製品構成・部品管理     |
| ALM         | アプリケーションライフサイクル管理  | 要求・設計・テスト連携   |

**重要な原則：各モデルの正本と責務を明確にすること。**

例えば、SysMLモデルにデータベースのすべてのカラム定義を重複して持たせるのではなく、データベース設計の正本を別に定義し、SysMLから参照する構成が望ましい場合があります。

## **7. SysMLを使ったシステム開発プロセス**

ここからは、実務でどの順序でモデルを作るべきかを整理します。

### **7.1 推奨する開発の流れ**

![From MBSE models to generated documents – Samares Engineering](images/duN_vLYxxU3HD_IrRxH-Ys0VzYKJhwAYdyaO7jZzzse2OaToNqyO2tkaQlNPolYqJvc2g7M1EY3gpuu8RwId6bCU2ZI2jN6i3_4PvcLUcG0X1sZwguMeusslTnpK3bA0wE_MPWdXarW1joAMnjLzU3w_-GmyvZyKV0LD48.jpg)

[samares-engineering.com](https://www.samares-engineering.com/en/2021/02/19/from-mbse-models-to-generated-documents/?utm_source=chatgpt.com)

基本的には、次のような流れを採用します。

1. **Stakeholder Analysis**

   ステークホルダー、利用者、関係組織を明確にする。
2. **Mission and Context Definition**

   システムの目的、境界、外部環境を定義する。
3. **Requirements Engineering**

   ステークホルダー要求、システム要求、制約を定義する。
4. **Functional Analysis**

   システムが実現すべき機能と振る舞いを整理する。
5. **Logical Architecture**

   実現手段に依存しない論理的な構成を設計する。
6. **Physical Architecture**

   ハードウェア、ソフトウェア、人員、設備などに責務を割り当てる。
7. **Interface Definition**

   内部・外部のインターフェースを定義する。
8. **Analysis and Trade-off**

   性能、コスト、信頼性、安全性などを分析・比較する。
9. **Verification and Validation Planning**

   要求の検証方法とシステムの妥当性確認方法を定義する。
10. **Implementation and Integration**

    各構成要素を実装・統合する。
11. **Verification and Validation**

    実装したシステムが要求と利用目的を満たすか確認する。

これは実践用の標準的な整理例であり、15288がこの順番や単一の開発ライフサイクルを強制するわけではありません。

### **7.2 要求から実装までの詳細化**

要求から実装まで、次のような階層でモデルを詳細化します。

1

**Stakeholder Need**

ステークホルダーの期待・目的

2

**Stakeholder Requirement**

ステークホルダー要求

3

**System Requirement**

システムが満たすべき条件

4

**Functional Architecture**

必要な機能と機能間の関係

5

**Logical Architecture**

論理構成と責務

6

**Physical Architecture**

実際の構成要素と配置

7

**Component Specification**

個々の要素の仕様

8

**Implementation**

ソフトウェア・ハードウェア等の実装

この階層は単純な一方向の変換ではありません。

各段階で、要求の詳細化、機能の分解、構造への割り当て、インターフェース定義、検証可能性の確認を繰り返します。

### **7.3 Functional ArchitectureとPhysical Architectureを分離する**

非常に重要な設計原則です。

例えば、自動車の自動ブレーキ機能を考えます。

**Functional Architecture**

- 周辺環境を認識する
- 障害物を検出する
- 衝突リスクを評価する
- 制動量を決定する
- ブレーキを作動させる

**Physical Architecture**

- カメラ
- レーダー
- 制御ECU
- ブレーキ制御装置
- ブレーキ機構

機能と物理的な構成を早い段階で混同すると、技術選択の変更や部品の交換が難しくなります。

まず機能を明確にし、その後に論理構成、物理構成へ展開することを推奨します。

ただし、機能と構造の詳細化は反復的に行い、物理的な制約によって機能設計を修正することも認めます。

## **8. 要求管理とトレーサビリティ**

SysMLを使う最大の価値の一つは、要求と設計・検証の関係をモデル全体で管理できることです。

### **8.1 要求の種類**

| 要求分類                      | 内容             |
| ------------------------- | -------------- |
| Stakeholder Requirement   | ステークホルダーが求めること |
| System Requirement        | システム全体が満たすべきこと |
| Functional Requirement    | 機能に関する要求       |
| Performance Requirement   | 性能に関する要求       |
| Interface Requirement     | インターフェースに関する要求 |
| Safety Requirement        | 安全性に関する要求      |
| Security Requirement      | セキュリティに関する要求   |
| Reliability Requirement   | 信頼性に関する要求      |
| Environmental Requirement | 環境条件に関する要求     |
| Operational Requirement   | 運用に関する要求       |
| Constraint                | 設計上の制約         |

要求の分類体系はプロジェクトの対象と標準に合わせて定義します。SysMLがこの分類名や階層をすべて固定しているわけではありません。

### **8.2 トレーサビリティの全体像**

**Stakeholder Needs**

利用者・組織の期待

関係・根拠・変更影響を追跡

**Stakeholder Requirements**

ステークホルダー要求

関係・根拠・変更影響を追跡

**System Requirements**

システム要求

関係・根拠・変更影響を追跡

**Functions / Behaviors**

機能・振る舞い

関係・根拠・変更影響を追跡

**Logical Components**

論理構成要素

関係・根拠・変更影響を追跡

**Physical Components**

物理構成要素

関係・根拠・変更影響を追跡

**Implementation**

実装成果物

関係・根拠・変更影響を追跡

**Verification Cases**

検証ケース・試験

トレーサビリティは単なる親子関係ではありません。

次のような関係を管理します。

| 関係         | 意味               |
| ---------- | ---------------- |
| Derive     | 上位要求から下位要求を導出    |
| Satisfy    | 設計要素が要求を満たす      |
| Verify     | 検証ケースが要求を検証する    |
| Refine     | モデル要素によって要求を詳細化  |
| Allocate   | 機能や責務を構成要素に割り当てる |
| Trace      | 一般的な追跡関係         |
| Specialize | 要素の特殊化           |
| Dependency | 要素間の依存関係         |

v1の関係名をそのままv2の構文や意味に置き換えるのではなく、各バージョンの仕様に従って扱います。

### **8.3 トレーサビリティの品質基準**

次のような状態をチェックします。

- 上位要求のない要求が存在していないか
- 導出根拠が不明な要求がないか
- 実現方法が定義されていない要求がないか
- 要求を満たす設計要素が特定されているか
- 要求に対する検証方法が定義されているか
- 検証結果が要求と結び付いているか
- 変更された要求の影響先を追跡できるか
- 不要になった要求や設計要素が残っていないか

**要求から検証までの双方向トレーサビリティを確立すること**を基本原則とします。

### **8.4 要求をモデル化する際の注意**

要求文をSysMLのRequirementに登録しただけでは不十分です。

要求には、少なくとも次の情報を持たせます。

| 属性                    | 説明     |
| --------------------- | ------ |
| ID                    | 一意の識別子 |
| Name                  | 要求名    |
| Text                  | 要求本文   |
| Rationale             | 要求の根拠  |
| Source                | 要求の出典  |
| Owner                 | 責任者    |
| Priority              | 優先度    |
| Category              | 分類     |
| Verification Method   | 検証方法   |
| Verification Criteria | 合否判定基準 |
| Status                | 状態     |
| Version               | バージョン  |
| Evidence              | 根拠・証拠  |

これらのうち、標準の要求属性として定義されるものと、プロジェクト独自に追加する管理属性を区別してください。

## **9. モデルの検証・妥当性確認・解析**

SysMLを単なる設計資料にしないためには、モデル自体を検証対象にする必要があります。

### **9.1 VerificationとValidation**

| 用語           | 意味    | 主な問い                  |
| ------------ | ----- | --------------------- |
| Verification | 検証    | 仕様・要求どおりに作られているか      |
| Validation   | 妥当性確認 | 本来の目的・利用者のニーズを満たしているか |

例：

自動ブレーキシステムの場合、

- Verification：指定された条件で所定の制動性能を達成できるか
- Validation：実際の運転環境で衝突回避という目的を達成できるか

この2つは別々に計画します。

### **9.2 Verification Method**

検証方法は、対象とリスクに応じて選択します。

| 方法            | 内容 | 例             |
| ------------- | -- | ------------- |
| Inspection    | 検査 | 設計・文書・構造の確認   |
| Analysis      | 解析 | 数値計算・シミュレーション |
| Demonstration | 実演 | 操作・動作の確認      |
| Test          | 試験 | 実機・ソフトウェアの試験  |

検証ケースには、対象要求、検証条件、入力、期待結果、合否基準、使用環境、証拠を関連付けます。

### **9.3 Analysis Caseの活用**

SysML v2ではAnalysis Caseを利用して解析の目的や前提、入力、出力を整理できます。

具体例：

- 性能解析
- 質量解析
- 電力・エネルギー解析
- 熱解析
- 信頼性解析
- コスト解析
- 安全性解析

解析の計算自体をすべてSysMLで実装する必要はありません。

専門的な解析ツールを利用し、SysMLモデルとの入出力・前提条件・結果を追跡可能にすることが重要です。

### **9.4 モデル品質の検査**

モデル品質は次の観点から確認します。

| 品質観点                  | 確認内容         |
| --------------------- | ------------ |
| Syntactic Correctness | 構文が正しい       |
| Semantic Correctness  | モデルの意味が正しい   |
| Completeness          | 必要な情報がそろっている |
| Consistency           | 要素間で矛盾がない    |
| Traceability          | 関連情報を追跡できる   |
| Verifiability         | 検証可能である      |
| Reusability           | 再利用できる       |
| Maintainability       | 変更・保守が容易     |
| Understandability     | 他者が理解できる     |
| Interoperability      | 他ツールと連携できる   |

モデル品質の検査をレビューだけに依存させず、自動チェック可能なものはルール化することを推奨します。

## **10. モデリング規約・設計ルール**

SysMLを組織的に使う場合、個人の裁量に任せず、共通のモデリング規約を整備することが重要です。

### **10.1 命名規約**

モデル要素には一意性と意味の分かりやすさを持たせます。

| 要素                | 推奨命名例                        |
| ----------------- | ---------------------------- |
| Package           | `VehicleArchitecture`        |
| Requirement       | `REQ-SYS-001`                |
| Part Definition   | `VehicleController`          |
| Part Usage        | `vehicleController`          |
| Action            | `DetectObstacle`             |
| State             | `Standby`                    |
| Port              | `sensorPort`                 |
| Interface         | `VehicleControlInterface`    |
| Value Type        | `VehicleSpeed`               |
| Constraint        | `MaximumBrakingDistance`     |
| Analysis Case     | `BrakingPerformanceAnalysis` |
| Verification Case | `VerifyBrakingPerformance`   |

推奨ルール：

1. IDは一意かつ変更に強いものにする。
2. 名前は対象の意味を表す。
3. 要素の種類に応じた命名パターンを決める。
4. 略語は組織内で定義する。
5. 名前に変更されやすい実装詳細を含めない。
6. 同じ意味の要素に異なる名称を乱用しない。

### **10.2 モデルの粒度**

モデルが粗すぎると分析や検証ができず、細かすぎると保守が難しくなります。

粒度は次の観点で決定します。

- 要求を割り当てられるか
- 責任範囲が明確か
- インターフェースを定義できるか
- 独立して検証できるか
- 変更影響を追跡できるか
- 再利用する価値があるか

例えば、システム全体を1つのBlockとして定義しただけでは、詳細な設計・検証には不十分です。

一方、すべての変数や処理命令をSysMLで表現することも推奨しません。

### **10.3 モデルの分割**

大規模モデルでは、適切なPackage分割が必要です。

推奨する分類例：

```
SystemModel
├── 00_Overview
├── 01_Stakeholders
├── 02_Requirements
├── 03_UseCases
├── 04_FunctionalArchitecture
├── 05_LogicalArchitecture
├── 06_PhysicalArchitecture
├── 07_Interfaces
├── 08_Behavior
├── 09_Constraints
├── 10_Analysis
├── 11_Verification
├── 12_Deployment
├── 90_Views
└── 99_Libraries
```

この構造は組織・プロジェクト向けの推奨例です。SysMLの標準パッケージ構造ではありません。

分割する際には、次の点に注意します。

- 要素の所有者を明確にする。
- Package間の依存方向を管理する。
- 循環依存を避ける。
- 共通モデルを再利用する。
- 同じ情報を複数箇所で重複定義しない。
- モデルの公開範囲を定義する。

### **10.4 モデル作成の原則**

以下を標準ルールとして採用することを推奨します。

| No. | 原則                   |
| --- | -------------------- |
| 1   | モデルの正本を明確にする         |
| 2   | 要求と設計を区別する           |
| 3   | 機能と物理構造を区別する         |
| 4   | 定義と使用を区別する           |
| 5   | 内部構造と外部インターフェースを区別する |
| 6   | 制御フローとデータフローを区別する    |
| 7   | 事実と設計上の仮定を区別する       |
| 8   | すべての重要な設計判断に根拠を残す    |
| 9   | 変更の影響範囲を追跡可能にする      |
| 10  | 図とモデルの整合性を維持する       |
| 11  | モデルの品質検査を実施する        |
| 12  | 検証可能性を設計段階から確保する     |

## **11. SysMLを利用した実践例**

SysMLの使い方を具体的に理解するため、情報システムを題材に考えます。

対象は、複数の利用者がWebブラウザーから利用する業務管理システムです。

### **11.1 システムの構成**

![Web App Architecture: Frontend, APIs, Backend, Data Storage, Cloud, and Monitoring | Satheesh p posted on the topic | LinkedIn](images/Ewgb7VDKfid4Lz_9fLvQ9z1xjVXaq-QkBjiOFCea0tdn7cJCbJXQjcU0fUh4Ky2o2oL15s_tqe7rheLqVzcGaceenFT3f6cl78K8MvY-x28GkHMv4r4JmLcgYS39s2Dj6FrWYdUO3-f1_LPUVWlWJw-tu-5fJy1mtHpxfl.jpg)

[linkedin.com](https://www.linkedin.com/posts/satheesh-p-625a87222_web-application-architecture-1-frontend-activity-7429961355883089920-GSb-?utm_source=chatgpt.com)

システム構成の例：

- Web Client
- API Gateway
- Application Service
- Authentication Service
- Database
- External Notification Service

### **11.2 要求の定義**

| ID          | 要求                             |
| ----------- | ------------------------------ |
| REQ-SYS-001 | システムは利用者の認証を行わなければならない         |
| REQ-SYS-002 | システムは権限に応じた機能アクセス制御を行わなければならない |
| REQ-SYS-003 | システムは業務データを永続化しなければならない        |
| REQ-SYS-004 | システムは処理結果を利用者に通知しなければならない      |
| REQ-SYS-005 | システムは定義された性能基準を満たさなければならない     |

実際の要求では、性能基準を具体的な数値、測定条件、対象範囲で定義します。

### **11.3 機能分解**

```
Business Management System
├── User Management
│   ├── Register User
│   ├── Authenticate User
│   └── Manage Permissions
├── Business Data Management
│   ├── Create Data
│   ├── Read Data
│   ├── Update Data
│   └── Delete Data
└── Notification Management
    ├── Generate Notification
    └── Deliver Notification
```

この段階では、どのプログラミング言語やフレームワークを使用するかを決める必要はありません。

### **11.4 構造への割り当て**

| 機能                              | 論理構成要素                 |
| ------------------------------- | ---------------------- |
| Authenticate User               | Authentication Service |
| Manage Permissions              | Authorization Service  |
| Create / Read / Update / Delete | Business Service       |
| Persist Data                    | Data Access Service    |
| Deliver Notification            | Notification Service   |

その後、各論理構成要素を実際のアプリケーション、DB、外部サービスなどに割り当てます。

### **11.5 振る舞いのモデル化**

例えば利用者認証の場合：

```
1. 利用者がログイン情報を入力
2. Web Clientが認証要求を送信
3. Authentication Serviceが認証情報を検証
4. User Repositoryから利用者情報を取得
5. 認証結果を判定
6. 認証成功の場合、認証情報を発行
7. 認証失敗の場合、エラーを返却
8. Web Clientが結果を表示
```

この処理をActivity DiagramとSequence Diagramで表現します。

また、認証セッションについてはState Machine Diagramで次の状態を管理できます。

```
Unauthenticated
    |
    | Successful Authentication
    v
Authenticated
    |
    | Session Timeout
    v
Expired
    |
    | Re-authentication
    v
Authenticated
```

### **11.6 SysMLと実装設計の接続**

SysMLモデルで定義した論理構成要素を、実際のソフトウェア設計に対応させます。

| SysML             | ソフトウェア設計              |
| ----------------- | --------------------- |
| System            | アプリケーション全体            |
| Part              | アプリケーション・サービス         |
| Port              | 外部公開インターフェース          |
| Interface         | API契約・通信契約            |
| Action            | アプリケーション処理            |
| State             | 業務・制御状態               |
| Requirement       | 機能・非機能要求              |
| Verification Case | テストケース                |
| Allocation        | モジュール・コンポーネントへの責務割り当て |

ただし、SysMLの要素とソースコードのクラス・メソッドは必ずしも1対1ではありません。

モデルとコードの対応関係は、プロジェクトの抽象化レベルに応じて定義します。

## **12. モデル管理と構成管理**

SysMLのモデルは、通常の文書以上に依存関係が多くなります。

そのため、モデル自体を構成管理の対象にします。

### **12.1 管理すべき情報**

| 管理項目             | 内容               |
| ---------------- | ---------------- |
| Model ID         | モデルの識別子          |
| Model Version    | モデルのバージョン        |
| Model Owner      | モデル責任者           |
| Model Status     | 作成・レビュー・承認状態     |
| Element ID       | 要素の識別子           |
| Baseline         | 承認済み基準モデル        |
| Change History   | 変更履歴             |
| Dependency       | モデル間依存関係         |
| Approval         | 承認記録             |
| Evidence         | 根拠・検証証拠          |
| Tool Version     | 利用ツールのバージョン      |
| Language Version | SysML仕様のバージョン    |
| Library Version  | 参照モデルライブラリのバージョン |

### **12.2 モデルの変更管理**

モデルの変更時には、次の流れを採用します。

1. 変更要求の登録
2. 変更理由の記録
3. 影響範囲の分析
4. 要求・設計・検証への影響確認
5. 変更承認
6. モデルの変更
7. 自動検査
8. レビュー
9. ベースライン更新
10. 変更履歴の保存

特に、要求変更が設計やテストに与える影響を追跡できることが重要です。

### **12.3 Gitによる管理**

SysML v2のテキスト記法は、Gitを利用した管理との親和性があります。

ただし、次の点は区別します。

- テキストファイルの差分
- モデル要素の意味的な差分
- 要素間の関係の変更
- モデルの整合性
- 変更の影響範囲

テキスト上の差分が小さくても、意味的な変更が大きい場合があります。

したがって、Gitのdiffだけでレビューを完結させないことを推奨します。

### **12.4 ベースライン管理**

重要なタイミングで承認済みモデルを固定します。

例：

- Stakeholder Requirements Baseline
- System Requirements Baseline
- Functional Architecture Baseline
- Logical Architecture Baseline
- Physical Architecture Baseline
- Verification Baseline
- System Design Baseline

ベースラインには、モデル本体だけでなく、仕様バージョン、モデルライブラリ、ツールバージョン、承認情報を記録します。

## **13. SysMLツール・開発環境**

SysMLでは、言語仕様への適合性と、ツールの実用性を分けて評価する必要があります。

### **13.1 主なツール候補**

**Cameo Systems Modeler**

![The Latest 2026x Release of CATIA Magic Cameo Products | Dassault Systèmes®](images/Gf7Z_oVgS7iBchf4fr-NRXhcbWbVy7uzQhM444hyiKqcqqeywgGbG6FbRhb33ml_Gly2YKvc9X05w0ECIf_SwJr4ssEB459nXPVAKQFdZrn4HG0XLOcZTcg5GFTPKAXku7u1fPrQEq_HLiEgM_rt_wg8bPpQXxys1Hah8y.jpg)

Dassault Systèmes

SysML v1を中心とした商用MBSE環境。大規模なシステムモデル、要求、設計、検証の管理を検討する候補。

[公式製品情報](https://www.3ds.com/products/catia/no-magic/cameo-systems-modeler?utm_source=chatgpt.com)

**Eclipse SysON**

![Welcome to SysON :: SysON Docs](images/Ak4CZk-ds3uC01Vd2Qx_dt5JdqXfKZGvw51r-EbZ2pvncYQ3mws7zsC__cC7Uwjg4p2Ek4Gh85FWWyJUb9YtX0I1pL0tb4UF9PwtERGuf8lBcrA8NJcPfpbhx-WM7ZLa95wjbj9jQx0uxZ5S3plBxjgP1IOAcIyZWSpA3X.jpg)

Eclipse Foundation

SysML v2を対象とするオープンソースのモデリング環境。

[公式プロジェクト](https://eclipse.dev/syson/?utm_source=chatgpt.com)

**SysML v2 Pilot Implementation**

![Different Approach to installing the SysML V2 Pilot implementation](images/mrVbY8xNMTN-hRPG-H7PjTLRHRXqTAuG6HYeeW9MQy5hs2DdvwmH8g1VVVNMPlG-sqyYOALQUKEdsR1AiAOnxwTRnCGLlfCj1_vf0ivsTcZMi_NtjgqAn3-oCcy6XTYjZrgrbtBdrTnBFT_Hq7tezdCKjBlfiRX_fc-gbt.jpg)

OMG Systems Modeling Community

SysML v2の言語・APIの参照実装やパイロット環境。仕様の学習や検証に有用。

[公式GitHubリリース](https://github.com/Systems-Modeling/SysML-v2-Release?utm_source=chatgpt.com)

**PTC Modeler**

![Introducing PTC Modeler 10.2: What’s New and Noteworthy  | PTC](images/0TZxlwphuCAFKWJcrX9rbXJwx0ihplcGMGlHlkPUy6BaFI_mslaPMQHFnC3kcn8KMgwEhjjVU8xXW9F0evvrYHFRlFOZxkbctxlDy85swo3124mcmLbZHkN123XpMN9g079pqNUrSDHWnEFPa3NFkNQAUlYDXNVuwUk3TH.jpg)

PTC

システムズエンジニアリングとモデルベース開発を支援する商用ツール候補。

[公式サイト](https://www.ptc.com/?utm_source=chatgpt.com)

**Enterprise Architect**

![Enterprise Architect version 14 | Sparx Systems](images/7yH9R0-oYlXj_0mUgtr_hjyRBSb-pzSDY3wehe8UGyhVl3A-5wWB_Ak5xZG-gvzZGpI6sZFex9Pg5udNUCARHVWb7262JNzsWvu14dYfTkmmQIsZHfrGK26Om9L6-8FQ5NI9Y3aJIX0UMF-o1YFYB6FCud6qHQHuvg0BgD.jpg)

Sparx Systems

UML・SysMLなど複数のモデリング表現を扱う統合モデル管理ツール候補。

[公式製品情報](https://sparxsystems.com/products/ea/?utm_source=chatgpt.com)

ここに挙げた製品は、すべて同じSysMLバージョンや機能を提供するわけではありません。導入時には各製品の現行リリース、対応仕様、API、モデル交換機能を個別に確認してください。

### **13.2 ツール選定の評価基準**

| 評価項目                    | 確認内容        |
| ----------------------- | ----------- |
| SysML v1対応              | 既存モデルの利用    |
| SysML v2対応              | 正式仕様への適合度   |
| KerML対応                 | 基盤モデルへの対応   |
| Textual Notation        | テキスト編集機能    |
| Graphical Notation      | 図の編集機能      |
| API                     | モデルの取得・更新   |
| Interoperability        | 他ツールとの交換    |
| Validation              | モデル検査       |
| Simulation              | 動作・数値解析     |
| Version Control         | Git等との連携    |
| Collaboration           | 複数人による共同作業  |
| Requirements Management | 要求管理        |
| Model Repository        | モデルリポジトリ    |
| Automation              | 自動生成・自動検査   |
| Licensing               | ライセンス・運用コスト |

### **13.3 SysML v2の参照実装について**

OMGのSysML v2リリースリポジトリでは、仕様、モデルライブラリ、サンプル、パイロット実装が公開されています。

2026年9月版のリリース情報も公開されており、パイロット実装が継続的に更新されていることを確認できます。

[image](https://www.google.com/s2/favicons?domain=https://github.com\&sz=32)

GitHub+2



ここで注意すべきなのは、次の3つを同一視しないことです。

1. 正式な言語仕様
2. OMGの参照・パイロット実装
3. 商用モデリング製品の実装

仕様に記載されている機能でも、個々のツールでの実装状況、制約、APIの成熟度は異なります。

## **14. 大規模システム開発への適用**

SysMLの価値が特に大きいのは、複数のサブシステム、技術領域、開発チームが関係する大規模プロジェクトです。

### **14.1 System of Systems**

System of Systems (SoS) は、複数の独立したシステムが連携して、より大きな目的を実現するシステムです。

例えば、スマートシティの場合：

- 交通管理システム
- 電力管理システム
- 防災システム
- 通信システム
- 行政情報システム

それぞれのシステムが独立した責任範囲を持ちながら、共通の目的を実現します。

SysMLでは、システム間の関係、インターフェース、情報の流れ、要求、責務をモデル化できます。

### **14.2 大規模モデルの分割方針**

次のような階層管理を推奨します。

```
Enterprise Model
│
├── System of Systems Model
│   │
│   ├── System A Model
│   │   ├── Requirements
│   │   ├── Architecture
│   │   ├── Behavior
│   │   └── Verification
│   │
│   ├── System B Model
│   │   ├── Requirements
│   │   ├── Architecture
│   │   ├── Behavior
│   │   └── Verification
│   │
│   └── System C Model
│
├── Shared Model Library
│
├── Interface Model
│
└── Common Requirements
```

特に重要なのは、共通モデルの所有権、インターフェースの変更管理、モデル間の依存関係です。

### **14.3 専門分野との連携**

| 分野                      | 連携対象           |
| ----------------------- | -------------- |
| Software Engineering    | UML、ソースコード、API |
| Mechanical Engineering  | CAD、CAE        |
| Electrical Engineering  | 回路設計、EDA       |
| Control Engineering     | 制御モデル、シミュレーション |
| Safety Engineering      | ハザード分析、安全要求    |
| Security Engineering    | 脅威分析、セキュリティ要求  |
| Reliability Engineering | FMEA、FTA、信頼性解析 |
| Manufacturing           | 製造工程、製品構成      |
| Operations              | 運用モデル、監視、保守    |

## **15. 安全性・セキュリティ・信頼性との統合**

SysMLを本格的なシステム開発に使用する場合、安全性・セキュリティ・信頼性を後付けにしないことが重要です。

### **15.1 関連標準**

| 標準            | 対象                       |
| ------------- | ------------------------ |
| ISO 26262     | 自動車の機能安全                 |
| IEC 61508     | 電気・電子・プログラマブル電子安全関連システム  |
| DO-178C       | 航空機搭載ソフトウェア              |
| DO-254        | 航空機搭載電子ハードウェア            |
| ISO/SAE 21434 | 自動車サイバーセキュリティ            |
| IEC 62443     | 産業オートメーション・制御システムのセキュリティ |
| ISO 31000     | リスクマネジメント                |
| IEC 60812     | FMEA・FMECA               |
| IEC 61025     | FTA                      |

### **15.2 モデルとの関連付け**

例えば、安全性については次の情報を関連付けます。

- Hazard
- Hazardous Situation
- Safety Goal
- Safety Requirement
- Safety Constraint
- Safety Mechanism
- Verification Case
- Safety Evidence

セキュリティについては次の情報を扱います。

- Asset
- Threat
- Threat Scenario
- Vulnerability
- Security Requirement
- Security Control
- Security Verification

これらの概念すべてがSysMLの標準要素として定義されているわけではありません。

SysMLの標準機能、ドメインライブラリ、独自のメタデータ・拡張モデルを使い分けます。

**安全性・セキュリティの専門分析そのものをSysMLだけで代替しないこと**も重要です。

## **16. AIとSysMLの統合**

SysML v2はテキスト記法と標準APIを持つため、AIによるモデル作成・検査・分析との親和性があります。

ただし、AIが生成したモデルをそのまま正しい設計とみなすべきではありません。

### **16.1 AIに適用できる作業**

| 作業       | AIの役割          |
| -------- | -------------- |
| 要求分析     | 要求の分類・整理       |
| 要求品質検査   | 曖昧性・矛盾・不完全性の検出 |
| モデル生成    | SysMLテキストの生成   |
| 構造分析     | 要素間の関係の分析      |
| トレーサビリティ | 関係の不足・不整合の検出   |
| 影響分析     | 変更影響の候補抽出      |
| モデルレビュー  | 設計上の問題の指摘      |
| ドキュメント生成 | モデルから仕様書を生成    |
| テスト設計    | 要求から検証ケースを導出   |
| モデル移行    | v1からv2への変換支援   |

### **16.2 推奨アーキテクチャ**

**Human Engineer**

要求・設計判断・承認

**AI Modeling Agent**

分析・生成・レビュー・修正案

**Modeling API / Model Gateway**

モデル取得・更新・検査の制御

**SysML Model**

モデル正本

**Rule Engine**

規約・品質検査

**Validation / Review / Baseline**

検査・レビュー・人間による承認

### **16.3 AIによるモデル生成の品質保証**

AIを使用する場合は、次のチェックを必須にすることを推奨します。

1. SysML構文検査
2. モデル意味検査
3. 要求との整合性検査
4. 要素間関係の整合性検査
5. トレーサビリティ検査
6. モデリング規約検査
7. 変更影響分析
8. 人間によるレビュー
9. 承認・ベースライン登録

また、AIの生成結果には、出典、根拠、前提条件、信頼度、生成履歴を付与することを推奨します。

AIが作成した設計判断と、人間が承認した設計判断は区別して管理します。

## **17. SysML導入時のアンチパターン**

導入時によく問題になるのは、言語の使い方よりもモデルの運用方法です。

| アンチパターン        | 問題            | 改善策                |
| -------------- | ------------- | ------------------ |
| 図を作ることが目的になる   | モデルが設計に活用されない | 利用目的を明確にする         |
| すべてをモデル化する     | モデルが巨大化する     | 必要な粒度を定義する         |
| 要求と設計が混在する     | 変更影響が不明確になる   | 責務を分離する            |
| 機能と物理構造が混在する   | 技術変更に弱くなる     | 論理・物理構造を分離する       |
| 図ごとに情報を重複する    | 不整合が発生する      | モデル正本を一元化する        |
| トレーサビリティがない    | 要求充足を説明できない   | 関係を管理する            |
| 検証計画が後回し       | 検証できない設計になる   | 初期段階で検証可能性を確保する    |
| 独自ルールが乱立する     | モデルの再利用性が低下する | 標準規約を整備する          |
| ツール依存が強すぎる     | 移行・交換が難しくなる   | 標準仕様・API・交換形式を確認する |
| AIの出力を無検証で採用する | 誤った設計が混入する    | 自動検査と人間の承認を必須にする   |
| モデルを更新しない      | 実装との乖離が発生する   | 変更管理と継続的な同期を行う     |

## **18. SysML実践のための導入ロードマップ**

最初から全機能を導入するより、段階的な導入を推奨します。

1. **Phase 1：基礎理解**
   - SysML v1/v2の理解
   - KerMLの基礎
   - SysMLのモデル概念
   - 主要な図・記法の習得

   学習段階
2. **Phase 2：モデリング規約の策定**
   - 命名規約
   - モデル分割
   - 要素ID
   - 粒度
   - 品質基準
   - レビュー規約

   標準化段階
3. **Phase 3：小規模PoC**
   - 対象システムを限定
   - 要求・構造・振る舞いをモデル化
   - 要求トレーサビリティを構築
   - モデル検査を実施

   試行段階
4. **Phase 4：MBSEプロセス統合**
   - ISO 15288との対応
   - ISO 29148との対応
   - ISO 42010との対応
   - 検証・妥当性確認
   - 構成管理・変更管理

   実務適用段階
5. **Phase 5：ツール・他分野との統合**
   - モデルリポジトリ
   - 標準API
   - Git・CI
   - CAD・CAE・ALM・PLM
   - モデル間連携

   統合段階
6. **Phase 6：高度化・自動化**
   - 自動品質検査
   - モデル生成
   - 解析自動化
   - AIエージェント
   - Digital Engineering

   高度化段階

## **19. SysML実践用チェックリスト**

導入・運用時の確認項目をまとめます。

**実践チェック**

# **0/28**

標準・仕様0/4

SysML v1/v2の使用バージョンが明確である

OMG仕様とISO規格の適用範囲を区別している

KerMLとSysML v2の関係を理解している

関連標準との役割分担が定義されている

方法論0/3

要求0/3

モデル0/5

トレーサビリティ0/3

品質0/2

検証0/2

管理0/2

統合0/2

AI0/2

チェック状態はこの画面内で管理します。

リセット

## **20. 参考資料・公式情報**

SysMLを正しく理解するためには、二次資料だけでなく、OMGの正式仕様やISOの標準文書を確認することを推奨します。

### **20.1 SysML・KerMLの公式仕様**

| 資料                                                                                                          | 用途            |
| ----------------------------------------------------------------------------------------------------------- | ------------- |
| [OMG SysML v2.0 Specification](https://www.omg.org/spec/SysML/2.0?utm_source=chatgpt.com)                   | SysML v2正式仕様  |
| [OMG KerML v1.0 Specification](https://www.omg.org/spec/KerML/1.0?utm_source=chatgpt.com)                   | SysML v2の基盤仕様 |
| [Systems Modeling API and Services](https://www.omg.org/spec/SystemsModelingAPI/1.0?utm_source=chatgpt.com) | モデル連携API      |
| [OMG SysML v1.7](https://www.omg.org/spec/SysML/1.7?utm_source=chatgpt.com)                                 | SysML v1正式仕様  |
| [OMG SysML Official Portal](https://www.omg.org/sysml/?utm_source=chatgpt.com)                              | 公式ポータル        |
| [SysML v2 Release Repository](https://github.com/Systems-Modeling/SysML-v2-Release?utm_source=chatgpt.com)  | サンプル・ライブラリ・実装 |

### **20.2 ISO・IEEE標準**

| 標準                      | 公式情報                                                                  |
| ----------------------- | --------------------------------------------------------------------- |
| ISO/IEC 19514:2017      | [ISO](https://www.iso.org/standard/65231.html?utm_source=chatgpt.com) |
| ISO/IEC/IEEE 15288:2023 | [ISO](https://www.iso.org/standard/81702.html?utm_source=chatgpt.com) |
| ISO/IEC/IEEE 29148:2018 | [ISO](https://www.iso.org/standard/72089.html?utm_source=chatgpt.com) |
| ISO/IEC/IEEE 42010:2022 | [ISO](https://www.iso.org/standard/74393.html?utm_source=chatgpt.com) |

### **20.3 MBSE関連の知識体系**

- [SEBoK - Model-Based Systems Engineering](https://sebokwiki.org/wiki/Model-Based_Systems_Engineering_\(MBSE\)?utm_source=chatgpt.com)
- [INCOSE](https://www.incose.org/?utm_source=chatgpt.com)
- [NASA Systems Engineering Handbook](https://www.nasa.gov/reference/systems-engineering-handbook/?utm_source=chatgpt.com)
- [OMG Systems Modeling Community](https://www.omg.org/sysml/?utm_source=chatgpt.com)

### **20.4 仕様を読む際の優先順位**

おすすめの学習順序は以下です。

1. SysMLの基本概念とモデル構造
2. SysML v1の9種類の図
3. SysML v2の言語構造
4. KerMLの基礎概念
5. SysML v2のテキスト記法
6. 要求・構造・振る舞いの関連付け
7. 解析・検証・ビュー
8. Systems Modeling API
9. MBSE方法論とライフサイクルへの適用

# **21. 総合的な推奨方針**

最後に、実際の組織標準としてSysMLを採用する場合の方針を整理します。

### **21.1 基本方針**

| 項目         | 推奨                    |
| ---------- | --------------------- |
| モデリング言語    | SysML v2を新規開発の基本候補とする |
| 既存資産       | SysML v1との共存を許容する     |
| システム開発プロセス | ISO/IEC/IEEE 15288    |
| 要求工学       | ISO/IEC/IEEE 29148    |
| アーキテクチャ記述  | ISO/IEC/IEEE 42010    |
| モデル管理      | モデルリポジトリ＋構成管理         |
| モデル記法      | テキストとグラフィカル表現を併用      |
| トレーサビリティ   | 要求から設計・実装・検証まで        |
| 品質管理       | 自動検査＋レビュー             |
| ツール連携      | SysML v2 APIを活用       |
| AI活用       | 生成・分析・検査の支援に利用        |

### **21.2 最も重要な考え方**

SysMLの導入で最も重要なのは、図をたくさん作ることではありません。

次の5つを実現することです。

1. **一貫性**：要求・機能・構造・振る舞い・検証が矛盾しない。
2. **追跡可能性**：設計判断の根拠と変更影響を追跡できる。
3. **検証可能性**：設計段階から要求を検証できる構造になっている。
4. **再利用性**：共通のモデルや設計資産を再利用できる。
5. **相互運用性**：他の設計・解析・実装ツールと連携できる。

そして、これらを実現するために、SysMLという言語だけでなく、MBSE方法論、モデリング規約、構成管理、品質管理を統合する必要があります。

## **22. ガイドラインのファイル管理案**

今回の内容を開発標準リポジトリに保存するのであれば、次のファイル名を推奨します。

**sysml-modeling-guideline.md**

推奨ファイル名

`docs/references/sysml/sysml-modeling-guideline.md`

**関連資料の分割案**

```
docs/references/sysml/
├── sysml-overview.md
├── sysml-modeling-guideline.md
├── sysml-v1-reference.md
├── sysml-v2-reference.md
├── sysml-modeling-conventions.md
├── sysml-requirements-modeling.md
├── sysml-architecture-modeling.md
├── sysml-behavior-modeling.md
├── sysml-traceability-guideline.md
├── sysml-model-quality-checklist.md
├── sysml-verification-validation-guideline.md
├── sysml-model-management-guideline.md
├── sysml-tool-integration-guideline.md
└── sysml-ai-assisted-modeling-guideline.md
```

この分割では、次の役割を持たせます。

- `overview`：SysMLの目的、概念、標準との関係
- `modeling-guideline`：全体的な実践方法と適用方針
- `v1-reference` / `v2-reference`：各バージョンの仕様と使い方
- `modeling-conventions`：命名、粒度、モデル分割など
- `requirements-modeling`：要求モデルの構築方法
- `architecture-modeling`：機能・論理・物理アーキテクチャ
- `behavior-modeling`：振る舞いのモデル化
- `traceability-guideline`：トレーサビリティ
- `model-quality-checklist`：品質検査
- `verification-validation-guideline`：検証・妥当性確認
- `model-management-guideline`：構成管理・変更管理
- `tool-integration-guideline`：API・ツール連携
- `ai-assisted-modeling-guideline`：AI活用と品質保証

**私の推奨は、今回の総合ガイドラインを共通の上位文書とし、詳細な実装ルール・品質基準・トレーサビリティ規約を独立文書として管理することです。**

特に、既に整備されているISO/IEC/IEEE 15288、29148、42010のガイドラインと相互参照させることで、要求工学・システムライフサイクル・アーキテクチャ記述・モデリングを一貫した開発標準として構成できます。
