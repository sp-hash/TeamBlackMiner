#!/bin/bash
# TBMiner - Conflux (CFX, octopus) on Binance Pool
# Set BINANCE_USER before starting. Binance Pool pays an account: set BINANCE_USER to your Binance Pool account name; the worker name is separate. Ports 443/1800/3333/8888. Check the Binance Pool page if this host does not connect.
# NVIDIA (CUDA) and AMD (OpenCL) cards are used together. Only one vendor: add --nvidia-only or --amd-only

RESTART="TRUE"
BINANCE_USER="your_binance_pool_account"
WORKER_NAME="$(hostname)"
POOL_HOST="cfx.poolbinance.com"
POOL_PORT="443"

cleanup ()
{
exit 0
}

trap cleanup SIGINT SIGTERM

while [ 1 ]
do
    ./TBMiner --algo octopus --hostname $POOL_HOST --port $POOL_PORT --wallet $BINANCE_USER --worker-name $WORKER_NAME --server-passwd x

    if [ $RESTART == "FALSE" ]
    then
        exit 0
    fi
    sleep 10
done
