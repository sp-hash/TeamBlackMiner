@echo off
rem TBMiner - Conflux (CFX, octopus) on HeroMiners
rem Set CFX_WALLET before starting. Wallet = base32 CFX address (cfx:...).
rem NVIDIA (CUDA) and AMD (OpenCL) cards are used together. Only one vendor: add --nvidia-only or --amd-only

Set CFX_WALLET=cfx:aa...
Set WORKER=%COMPUTERNAME%
Set POOL_HOST=de.conflux.herominers.com
Set POOL_PORT=1170

:loop
    TBMiner --algo octopus --hostname %POOL_HOST% --port %POOL_PORT% --wallet %CFX_WALLET% --worker-name %WORKER% --server-passwd x
    timeout 10
goto :loop
