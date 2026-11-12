#!/bin/bash
# TBMiner - Conflux (CFX, octopus) on WoolyPooly
# Set CFX_WALLET before starting. Wallet = base32 CFX address (cfx:...). Solo port: 3095.
# NVIDIA (CUDA) and AMD (OpenCL) cards are used together. Only one vendor: add --nvidia-only or --amd-only

RESTART="TRUE"
CFX_WALLET="cfx:aa..."
WORKER_NAME="$(hostname)"
POOL_HOST="pool.eu.woolypooly.com"
POOL_PORT="3094"

cleanup ()
{
exit 0
}

trap cleanup SIGINT SIGTERM

while [ 1 ]
do
    ./TBMiner --algo octopus --hostname $POOL_HOST --port $POOL_PORT --wallet $CFX_WALLET --worker-name $WORKER_NAME --server-passwd x

    if [ $RESTART == "FALSE" ]
    then
        exit 0
    fi
    sleep 10
done
