# latex-template

日本語の技術文書や研究メモを素早く書き始めるための LaTeX テンプレートです。  
`uplatex + upbibtex + dvipdfmx + latexmk` を前提にしており、`template.tex` を編集してそのまま PDF を生成できます。

このリポジトリでは次を確認済みです。

```bash
latexmk -pdfdvi -interaction=nonstopmode template.tex
```

生成物は `build/template.pdf` に出力されます。

## 特徴

- 日本語の技術文書向けの `jsarticle` と、日本語の IEEE 形式の草稿向けの `IEEEtran_ja` を収録
- 2 段組みのサンプル文書を同梱
- 数式、図、複数図、表、参考文献の最小例を収録
- `cleveref` による参照表記を日本語・英語で切り替え可能
- `algorithm` / `algpseudocode`、`TikZ`、`pgfplots` などをあらかじめ読み込み
- 講義ノート向けの定理・定義・演習環境を追加できる
- `latexmkrc` により中間生成物を `build/` に集約

## ディレクトリ構成

```text
.
├── template.tex                    # jsarticle の本文例
├── template_ieee_ja.tex            # 日本語の IEEE 形式の本文例
├── IEEEtran_ja.cls                 # upLaTeX 用の日本語クラス
├── IEEEtran.cls                    # IEEEtran_ja が読み込む基底クラス
├── references.bib                  # BibTeX のサンプル
├── latexmkrc                       # ビルド設定
├── preamble/
│   ├── preamble_common.tex         # 共通パッケージ・マクロ
│   ├── preamble_ja.tex             # 日本語参照設定
│   ├── preamble_en.tex             # 英語参照設定
│   ├── preamble_ieee.tex           # IEEE 論文用の定理、参照、PDF リンク
│   └── preamble_lecturenote.tex    # 定理・定義・演習などの追加環境
└── figs/
    ├── big.pdf
    ├── small1.pdf
    ├── small2.pdf
    └── figures.pptx                # サンプル図の元データ
```

## 必要環境

以下のコマンドが使える TeX 環境を想定しています。

- `uplatex`
- `upbibtex`
- `dvipdfmx`
- `latexmk`

TeX Live を入れていれば概ね揃います。

## 使い方

### 1. 本文を編集する

まずは `template.tex` を編集します。タイトル、著者名、各節の本文はすでに最小例が入っています。

```tex
\title{タイトル}
\author{著者}
```

図は `figs/`、参考文献は `references.bib` を使う前提です。

### 2. ビルドする

```bash
latexmk template.tex
```

`latexmkrc` があるため、実際には `uplatex -> upbibtex -> dvipdfmx` の設定でビルドされ、出力は `build/` にまとまります。

出力先:

```text
build/template.pdf
```

自動監視したい場合:

```bash
latexmk -pvc template.tex
```

中間生成物を消したい場合:

```bash
latexmk -C template.tex
```

### 3. ファイル名を変える

新しい文書として使う場合は、`template.tex` を複製して好きな名前に変えて構いません。  
たとえば `report.tex` をビルドすると、出力は `build/report.pdf` になります。

## 日本語で IEEE 形式の草稿を書く

`template_ieee_ja.tex` は、概要・キーワード・定理・証明・文献引用を含む本文例です。
リポジトリのルートで次を実行すると、`build/template_ieee_ja.pdf` が生成されます。

```bash
latexmk template_ieee_ja.tex
```

新しい原稿では、冒頭に次の 2 行を書きます。

```tex
\documentclass[journal,10pt,dvipdfmx]{IEEEtran_ja}
\input{preamble/preamble_ieee.tex}
```

`IEEEtran_ja.cls` は同梱の `IEEEtran.cls` にクラスオプションを渡し、見出しや図表名を日本語にします。
和文フォントには `pxchfon` と原ノ味フォント、参考文献には TeX 環境の `IEEEtran.bst` を使います。
論文用プリアンブルは日本語のしおりと相互参照のリンクを設定し、`theorem` 環境を「定理」と表示します。
英語原稿ではクラス名を `IEEEtran` にすると、同じプリアンブルで英語の参照名と「Theorem」を使えます。

## 言語設定

初期状態では `template.tex` で日本語向けプリアンブルを読み込んでいます。

```tex
\input{preamble/preamble_ja.tex}
```

英語表記の参照に切り替えたい場合は、これを次のように変更します。

```tex
\input{preamble/preamble_en.tex}
```

`preamble_common.tex` は両者から共通で読み込まれます。
数式では `\conj{z}` が上線、`\conj*{z}` が右肩の星で複素共役を表します。
最大化問題の演算子には `\maximize_{x}` を使えます。

## BibTeX の引用キー

`references.bib` の引用キーは、**第 1 著者の姓（last name）＋ 発表年（西暦 4 桁）＋ タイトルの先頭語**を区切りなしでつなぎ、英字を小文字にします。
英語タイトルの先頭にある冠詞 `a`、`an`、`the` は大文字・小文字を問わず読み飛ばします。
和文タイトルに英題がない場合は、先頭語をローマ字で書きます。同じキーが重なる場合は末尾に `a`、`b` などを付けます。

| 第 1 著者の姓 | 発表年 | タイトル | 引用キー |
| --- | --- | --- | --- |
| Last | 2013 | An Example of a Conference Paper | `last2013example` |
| Researcher | 2021 | 完璧な論文のタイトル | `researcher2021kanpeki` |

本文の `\cite{last2013example}` には、`references.bib` のエントリと同じキーを書きます。

## 講義ノート向け拡張

講義ノートで定理、定義、補題、例、演習問題を枠で囲むには、言語用プリアンブルに加えて `preamble_lecturenote.tex` を読み込みます。
講義ノート用と IEEE 論文用はそれぞれ `theorem` を定義するため、原稿に合わせてどちらか一方を選びます。

```tex
\input{preamble/preamble_ja.tex}
\input{preamble/preamble_lecturenote.tex}
```

追加される主な環境:

- `df` : 定義
- `theo` : 定理
- `prop` : 命題
- `lem` : 補題
- `ex` : 例
- `exc` : 演習問題
- `prac` : 例題
- `board` : 強調ボックス

## このテンプレートに含まれる内容

`template.tex` には次の書き方の例が入っています。

- 本文と段落
- 数式と `\label` / `\cref`
- 通常の図と 2 段抜き図
- `subcaption` を使った複数図
- 表
- BibTeX による参考文献参照

最初に内容を消して使い始めるより、例を残したまま必要箇所を書き換える方が早いです。

## ライセンス

テンプレートのライセンスは [MIT License](LICENSE) です。
同梱の IEEEtran クラスには LaTeX Project Public License 1.3 が適用されます。[IEEEtran.cls のライセンス表記](IEEEtran.cls)
