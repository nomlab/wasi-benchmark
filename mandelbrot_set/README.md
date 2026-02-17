# マンデルブロ集合計算プログラム
# 概要
マンデルブロ集合計算プログラムは，CPU を用いた計算処理のみの性能を測定するためのプログラムである．
画像の幅と高さを引数として，各ピクセルの座標を複素数に変換，マンデルブロ集合に含まれるか計算する．
ネイティブ，Wasm それぞれの性能を測定する．

## 要件
1. Rust
2. Wasmtime

## ベンチマーク実行方法
1. このリポジトリをクローン
```
git clone git@github.com:nomlab/wasi-benchmark.git
```
2. ビルド
```
$ cd simple-wasm-receiver
$ cargo build --release
$ cargo build --target wasm-32-wasip1-threads --release
```
3. ログを保存するディレクトリを準備
```
$ mkdir log
$ mkdir log/native
$ mkdir log/wasm
```
4. ベンチマークスクリプトを実行
```
# ベンチマーク実行により以下のログが作成される
# log/native/LOG_DIR/
# log/native/LOG_DIR/40 log files
# log/wasm/LOG_DIR/
# log/wasm/LOG_DIR/40 log files
$ ./script/run.sh

# LOG_DIR format: YearMonthDate-HourMinuteSecond
# example: 20260207-143627
```
6. 時間あたりの計算ピクセル数を比較するグラフを作成
```
# 以下のファイルが作成される
# GRAPH_FILE.pdf
# GRAPH_FILE format: YearMonthDate-HourMinuteSecond
# example: 20260207-143627
$ ./script/to_ratio_graph.py log/wasm/LOG_DIR log/native/LOG_DIR
```

## スクリプト
| Script Name       | Description |
|:------------------|:------------|
| run.sh            | ネイティブ，Wasm の順にベンチマークを実行する |
| to_ratio_graph.py | ネイティブ，Wasm のログから比較用グラフを作成する |

