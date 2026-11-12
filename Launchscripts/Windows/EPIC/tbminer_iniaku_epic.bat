@echo off
rem TBMiner - Epic Cash (EPIC, epicpow) on iniaku.my.id
rem Set EPIC_WALLET before starting. Pools: id. / us. / au. / eu. .epic.iniaku.my.id - port 3333 plain, 3334 SSL (add --ssl --ssl-port 3334 instead of --port). Worker suffixes on this pool: -gpu = ProgPoW, -cpu = RandomX, -cuckoo = Cuckoo.
rem NVIDIA (CUDA) and AMD (OpenCL) cards are used together. Only one vendor: add --nvidia-only or --amd-only

Set EPIC_WALLET=your_epicbox_address
Set WORKER=%COMPUTERNAME%
Set POOL_HOST=id.epic.iniaku.my.id
Set POOL_PORT=3333

:loop
    TBMiner --algo epicpow --hostname %POOL_HOST% --port %POOL_PORT% --wallet %EPIC_WALLET% --worker-name %WORKER%-gpu
    timeout 10
goto :loop
