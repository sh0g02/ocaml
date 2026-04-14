# OCaml競技プログラミング環境

このディレクトリは、`dune` を使ってOCamlで競技プログラミングを書くための最小構成です。

## 前提

この環境では、すでに以下が利用可能でした。

- `ocaml` 5.1.1
- `opam`
- `dune`

## ファイル構成

- `dune-project`: プロジェクト定義
- `bin/main.ml`: 提出コードを書いていく場所
- `bin/dune`: 実行ファイル定義
- `problems/practice01.md`: 練習問題
- `problems/practice01.in`: サンプル入力
- `problems/practice02.md`: 第2問
- `problems/practice02.in`: 第2問のサンプル入力

## 実行方法

ビルド:

```sh
dune build
```

実行:

```sh
dune exec ./bin/main.exe
```

入力付きで実行:

```sh
printf "3\n1 2 3\n" | dune exec ./bin/main.exe
```

サンプル入力ファイルを使って実行:

```sh
dune exec ./bin/main.exe < problems/practice01.in
```

第2問のサンプル入力で実行:

```sh
dune exec ./bin/main.exe < problems/practice02.in
```

## 使い方

`bin/main.ml` に解答を書きます。

テンプレートには以下の関数を入れてあります。

- `next ()`: 次のトークンを文字列で読む
- `next_int ()`: 次のトークンを `int` で読む
- `next_int64 ()`: 次のトークンを `int64` で読む
- `next_float ()`: 次のトークンを `float` で読む

## 練習問題

最初の練習として、`problems/practice01.md` を追加してあります。

少しだけ難しくした第2問として、`problems/practice02.md` も追加してあります。

流れは次の通りです。

1. `problems/practice01.md` または `problems/practice02.md` で問題文を読む
2. `bin/main.ml` に解答を書く
3. `dune exec ./bin/main.exe < problems/practice01.in` あるいは `problems/practice02.in` で確認する

現在の `bin/main.ml` には、第2問の解答例が入っています。

## 提出時の流れ

1. `bin/main.ml` に解答を書く
2. `dune exec ./bin/main.exe < input.txt` で確認する
3. オンラインジャッジに提出するコードへ整える

必要なら次に、

- AtCoder向けのスニペット追加
- `ocamlformat` 設定
- 入力パーサをもっと高速な版に変更
- VS Code / Cursor向け設定

まで続けて整えられます。
