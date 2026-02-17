#!/usr/bin/bash

# make logfile
dateandtime=$(date '+%Y%m%d-%H%M%S')
touch ../log/native/$dateandtime.log
touch ../log/wasmtime/$dateandtime.log

# set argment
width=16000
hight=12000

# execute native implement
for i in `seq 40`
do
    command="../target/release/mandelbrot_set -w $width -h $hight -t $i"
    echo "$command >> ../log/native/$dateandtime.log"
    $command >> ../log/native/$dateandtime.log
done

sleep 2

# execute wasmtime implement
for i in `seq 40`
do
    command="wasmtime -S threads ../target/wasm32-wasip1-threads/release/mandelbrot_set.wasm -w $width -h $hight -t $i"
    echo "$command >> ../log/wasmtime/$dateandtime.log"
    $command >> ../log/wasmtime/$dateandtime.log
done

