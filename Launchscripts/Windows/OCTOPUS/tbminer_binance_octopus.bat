@echo off
rem TBMiner - Conflux (CFX, octopus) on Binance Pool
rem Set BINANCE_USER before starting. Binance Pool pays an account: set BINANCE_USER to your Binance Pool account name; the worker name is separate. Ports 443/1800/3333/8888. Check the Binance Pool page if this host does not connect.
rem NVIDIA (CUDA) and AMD (OpenCL) cards are used together. Only one vendor: add --nvidia-only or --amd-only

Set BINANCE_USER=your_binance_pool_account
Set WORKER=%COMPUTERNAME%
Set POOL_HOST=cfx.poolbinance.com
Set POOL_PORT=443

:loop
    TBMiner --algo octopus --hostname %POOL_HOST% --port %POOL_PORT% --wallet %BINANCE_USER% --worker-name %WORKER% --server-passwd x
    timeout 10
goto :loop
