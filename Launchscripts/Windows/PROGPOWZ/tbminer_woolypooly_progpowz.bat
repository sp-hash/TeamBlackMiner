@echo off
rem TBMiner - Zano (ZANO, progpowz) on WoolyPooly
rem Set ZANO_WALLET before starting. Wallet = Zano address (iZ...).
rem NVIDIA (CUDA) and AMD (OpenCL) cards are used together. Only one vendor: add --nvidia-only or --amd-only

Set ZANO_WALLET=iZ...
Set WORKER=%COMPUTERNAME%
Set POOL_HOST=pool.eu.woolypooly.com
Set POOL_PORT=3146

:loop
    TBMiner --algo progpowz --hostname %POOL_HOST% --port %POOL_PORT% --wallet %ZANO_WALLET% --worker-name %WORKER%
    timeout 10
goto :loop
