# API
TBMiner has a small built-in read-only HTTP API, enabled with `--api`.

It is used by profit switchers, rig monitors and other tools that need to know what the miner is doing.

Two versions are available, selected with `--api-version`: 1.3 (below) and 1.4, which also covers dual mining (see [API v1.4](#api-v14)).

Since v2.46 hashrates (`total_hashrate` and the per-device `hashrate`) are reported with decimals, for example `24132474.37`. Parse them as floating point numbers. The examples below were captured with older versions and show whole numbers.

# API (v1.3)

## Default values
- Default ip is 127.0.0.1
- Default port is 4068. Change with `--api-ip` and `--api-port`.

## Available api commands
- help -- Overview of available commands.
- miner -- Basic information about the miner and a totals overview.
- threads -- Stats for all working gpu threads.
- pool -- Information about the pool in use.
- summary -- Miner, threads and pool info (all above)

## Detailed list of api requests and responses
```plain
http://127.0.0.1:4068/help
```
```json
{
    "commands":

    [
        "help",
        "miner",
        "threads",
        "pool",
        "summary"
    ]
}
```
```plain
http://127.0.0.1:4068/miner
```
```json
{
    "name":"TBMiner",
    "version":"1.24",
    "api_version":"1.3",
    "num_gpu_threads":1,
    "total_hashrate":24132474,
    "total_accepted":2,
    "total_rejected":0,
    "total_stale":0,
    "uptime_minutes":5
}
```
```plain
"name"              -- Name of the miner.
"version"           -- Miner version number.
"api_version"       -- Current api version number. Any change will increase number.
"num_gpu_threads"   -- Total number of working gpu threads for the miner.
"total_hashrate"    -- Total hashrate for all working gpu threads. Not formatted.
"total_accepted"    -- The miner's total accepted shares for algorithm in use. A sum of all working gpu threads.
"total_rejected"    -- The miner's total rejected shares for algorithm in use. A sum of all working gpu threads.
"total_stale"       -- The miner's total stale shares for algorithm in use. A sum of all working gpu threads.
"uptime_minutes"    -- Miner uptime in minutes.
```
```plain
http://127.0.0.1:4068/threads
```
```json
{
    "0":

    {
        "gpu":0,
        "pcie_id":0,
        "board_name":"NVIDIA GeForce GTX 1070",
        "type":"Cuda",
        "xintensity": 400,
        "gpu_temp":76,
        "mem_temp":0,
        "fan":56,
        "core_clock":1860,
        "mem_clock":3802,
        "watt":138,
        "hashrate":23644237,
        "accepted":2,
        "rejected":0,
        "stale":0
    }
}
```
```plain
"gpu"           -- GPU id. Might not be the same order as PCIe id.
"pcie_id"       -- PCIe device id. The physical placement of the GPU card.
"board_name"    -- Name of the GPU card.
"type"          -- Type of mining by thread. Cuda or OpenCL.
"xintensity"    -- The GPU threads intensity setting.
"gpu_temp"      -- GPU temperature.
"mem_temp"      -- GPU memory temperature if available.
"fan"           -- Fan speed in percentage.
"core_clock"    -- The GPU core clock.
"mem_clock"     -- The GPU memory clock.
"watt"          -- Current power draw for the GPU.
"hashrate"      -- Current hashrate for the GPU thread. Not formatted.
"accepted"      -- The GPU threads number of accepted shares for algorithm in use.
"rejected"      -- The GPU threads number of rejected shares for algorithm in use.
"stale"         -- The GPU threads number of stale shares for algorithm in use.
```
```plain
http://127.0.0.1:4068/pool
```
```json
{
    "url":"eu1.ethermine.org",
    "port":4444,
    "worker":"fr",
    "algo":"ethash",
    "job":"bbcd54",
    "epoch":444,
    "block":0,
    "diff":1,
    "ping":24
}
```
```plain
"url"       -- The pool in use.
"port"      -- The pool port in use.
"worker"    -- The worker registered on pool.
"algo"      -- The algorithm in use by the miner.
"job"       -- Current work. Latest work from pool.
"epoch"     -- The epoch number for the currency.
"block"     -- Block height if provided by pool protocol.
"diff"      -- Pool difficulty in double floating point precision.
"ping"      -- Pool ping in milliseconds.
```
```plain
http://127.0.0.1:4068/summary
```
```plain
(Contains all of the above information)
```

# API (v1.4)

Version 1.4 is a small update of 1.3:

- Each device thread includes its algorithm.
- With dual mining there can be more than one thread per GPU and more than one pool.
- All output is valid JSON.

```json
{
  "miner": {
    "name": "TBMiner",
    "version": "1.82",
    "api_version": "1.4",
    "num_gpu_threads": 2,
    "total_hashrate": 2360594,
    "total_accepted": 18,
    "total_rejected": 0,
    "total_stale": 0,
    "uptime_minutes": 3
  },
  "pool": {
    "0": {
      "url": "eu.crazypool.org",
      "port": 7000,
      "worker": "debug",
      "algo": "etchash",
      "job": "e921a6c1",
      "epoch": 280,
      "block": 0,
      "diff": 2.0000000009313013,
      "ping": 54.5
    },
    "1": {
      "url": "pool.eu.woolypooly.com",
      "port": 3102,
      "worker": "debug",
      "algo": "verthash",
      "job": "00000589",
      "epoch": 0,
      "block": 0,
      "diff": 0,
      "ping": 65.36842105263158
    }
  },
  "devices": {
    "0": {
      "gpu": 0,
      "pcie_id": 9,
      "board_name": "NVIDIA GeForce RTX 3080",
      "type": "Cuda",
      "algo": "etchash",
      "xintensity": 256,
      "gpu_temp": 66,
      "mem_temp": 0,
      "fan": 82,
      "core_clock": 1740,
      "mem_clock": 9501,
      "watt": 219,
      "hashrate": 819503,
      "dag": false,
      "accepted": 0,
      "rejected": 0,
      "stale": 0
    },
    "1": {
      "gpu": 0,
      "pcie_id": 9,
      "board_name": "NVIDIA GeForce RTX 3080",
      "type": "Cuda",
      "algo": "verthash",
      "xintensity": 0,
      "gpu_temp": 66,
      "mem_temp": 0,
      "fan": 82,
      "core_clock": 1740,
      "mem_clock": 9501,
      "watt": 219,
      "hashrate": 1500117,
      "dag": false,
      "accepted": 18,
      "rejected": 0,
      "stale": 0
    }
  }
}
```
