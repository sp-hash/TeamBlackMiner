#!/bin/bash
# TBMiner - Conflux (CFX, octopus) on Nanopool
# Set CFX_WALLET before starting. Wallet = base32 CFX address (cfx:...). SSL port: 10543 (add --ssl --ssl-port 10543 instead of --port).
# NVIDIA (CUDA) and AMD (OpenCL) cards are used together. Only one vendor: add --nvidia-only or --amd-only

RESTART="TRUE"
CFX_WALLET="cfx:aa..."
WORKER_NAME="$(hostname)"
POOL_HOST="cfx-eu1.nanopool.org"
POOL_PORT="10500"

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
