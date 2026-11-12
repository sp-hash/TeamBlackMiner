@echo off
rem TBMiner - Conflux (CFX, octopus) on F2Pool
rem Set F2POOL_USER before starting. F2Pool pays an account, not a wallet address: set F2POOL_USER to your F2Pool account name; the worker name is separate.
rem NVIDIA (CUDA) and AMD (OpenCL) cards are used together. Only one vendor: add --nvidia-only or --amd-only

Set F2POOL_USER=your_f2pool_account
Set WORKER=%COMPUTERNAME%
Set POOL_HOST=cfx.f2pool.com
Set POOL_PORT=6800

:loop
    TBMiner --algo octopus --hostname %POOL_HOST% --port %POOL_PORT% --wallet %F2POOL_USER% --worker-name %WORKER% --server-passwd x
    timeout 10
goto :loop
