# latex-template

日本語の技術文書や研究メモを素早く書き始めるための LaTeX テンプレートです。  
`uplatex + upbibtex + dvipdfmx + latexmk` を前提にしており、`template.tex` を編集してそのまま PDF を生成できます。

このリポジトリでは次を確認済みです。

```bash
latexmk -pdfdvi -interaction=nonstopmode template.tex
```

生成物は `build/template.pdf` に出力されます。

## 特徴

- 日本語向けの `jsarticle` ベース
- 2 段組みのサンプル文書を同梱
- 数式、図、複数図、表、参考文献の最小例を収録
- `cleveref` による参照表記を日本語・英語で切り替え可能
- `algorithm` / `algpseudocode`、`TikZ`、`pgfplots` などをあらかじめ読み込み
- 講義ノート向けの定理・定義・演習環境を追加できる
- `latexmkrc` により中間生成物を `build/` に集約

## ディレクトリ構成

```text
.
├── template.tex                    # ひな形となる本文
├── references.bib                  # BibTeX のサンプル
├── latexmkrc                       # ビルド設定
├── preamble/
│   ├── preamble_common.tex         # 共通パッケージ・マクロ
│   ├── preamble_ja.tex             # 日本語参照設定
│   ├── preamble_en.tex             # 英語参照設定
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

## 講義ノート向け拡張

定理、定義、補題、例、演習問題などを使いたい場合は、言語用プリアンブルに加えて `preamble_lecturenote.tex` を読み込みます。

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

このリポジトリは [MIT License](LICENSE) で公開されています。
