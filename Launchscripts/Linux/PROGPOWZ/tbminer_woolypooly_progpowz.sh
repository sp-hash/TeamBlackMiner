#!/bin/bash
# TBMiner - Zano (ZANO, progpowz) on WoolyPooly
# Set ZANO_WALLET before starting. Wallet = Zano address (iZ...).
# NVIDIA (CUDA) and AMD (OpenCL) cards are used together. Only one vendor: add --nvidia-only or --amd-only

RESTART="TRUE"
ZANO_WALLET="iZ..."
WORKER_NAME="$(hostname)"
POOL_HOST="pool.eu.woolypooly.com"
POOL_PORT="3146"

cleanup ()
{
exit 0
}

trap cleanup SIGINT SIGTERM

while [ 1 ]
do
    ./TBMiner --algo progpowz --hostname $POOL_HOST --port $POOL_PORT --wallet $ZANO_WALLET --worker-name $WORKER_NAME

    if [ $RESTART == "FALSE" ]
    then
        exit 0
    fi
    sleep 10
done
