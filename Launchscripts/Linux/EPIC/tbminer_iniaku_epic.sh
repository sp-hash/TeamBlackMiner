#!/bin/bash
# TBMiner - Epic Cash (EPIC, epicpow) on iniaku.my.id
# Set EPIC_WALLET before starting. Pools: id. / us. / au. / eu. .epic.iniaku.my.id - port 3333 plain, 3334 SSL (add --ssl --ssl-port 3334 instead of --port). Worker suffixes on this pool: -gpu = ProgPoW, -cpu = RandomX, -cuckoo = Cuckoo.
# NVIDIA (CUDA) and AMD (OpenCL) cards are used together. Only one vendor: add --nvidia-only or --amd-only

RESTART="TRUE"
EPIC_WALLET="your_epicbox_address"
WORKER_NAME="$(hostname)"
POOL_HOST="id.epic.iniaku.my.id"
POOL_PORT="3333"

cleanup ()
{
exit 0
}

trap cleanup SIGINT SIGTERM

while [ 1 ]
do
    ./TBMiner --algo epicpow --hostname $POOL_HOST --port $POOL_PORT --wallet $EPIC_WALLET --worker-name $WORKER_NAME-gpu

    if [ $RESTART == "FALSE" ]
    then
        exit 0
    fi
    sleep 10
done
