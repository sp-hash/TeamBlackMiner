#!/bin/bash
# TBMiner - Conflux (CFX, octopus) on F2Pool
# Set F2POOL_USER before starting. F2Pool pays an account, not a wallet address: set F2POOL_USER to your F2Pool account name; the worker name is separate.
# NVIDIA (CUDA) and AMD (OpenCL) cards are used together. Only one vendor: add --nvidia-only or --amd-only

RESTART="TRUE"
F2POOL_USER="your_f2pool_account"
WORKER_NAME="$(hostname)"
POOL_HOST="cfx.f2pool.com"
POOL_PORT="6800"

cleanup ()
{
exit 0
}

trap cleanup SIGINT SIGTERM

while [ 1 ]
do
    ./TBMiner --algo octopus --hostname $POOL_HOST --port $POOL_PORT --wallet $F2POOL_USER --worker-name $WORKER_NAME --server-passwd x

    if [ $RESTART == "FALSE" ]
    then
        exit 0
    fi
    sleep 10
done
