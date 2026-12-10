#!/bin/bash
# MareNostrum5 ACC (1 GPU) wrapper: 33-year simulation, trained atmosphere forced by observed SST, initialized 1984-01-01
#   atmosphere: models/dlwp (trained)
#   ocean:      models/ocean-forcing-model (prescribed; SST from the 3H observation store, via --ocean-gt-dataset)
#   Not the AIMIP daily SST product (that zarr is not on MN5): set OCEAN_GT_DATASET to use another store.
# Submit from alogin (`ssh mn5`) with the repo root as working directory (pass --chdir=<repo>).
# Defaults below are the cheap debug settings (acc_debug, max 2h, ONE submitted job per user at a time).
# A short test:   sbatch --chdir=<repo> --export=ALL,END=1984-01-17 testing/scripts/mn5/sim_dlwp-oceanforcing_33yr.sbatch
# The real run:   sbatch --chdir=<repo> --qos=acc_bsces --time=<HH:MM:SS> testing/scripts/mn5/sim_dlwp-oceanforcing_33yr.sbatch
# Overridable (--export=ALL,VAR=...): INIT, END, OUTPUT_DIR, GPU_CHECK=1 (run real GPU ops before the sim),
# CHECK_ONLY=1. See coupled_sim_common.sh for data defaults (observation stores on MN5 scratch).

#SBATCH --job-name=dlwp_oceanforcing_33yr
#SBATCH --account=bsc32
#SBATCH --qos=acc_debug
#SBATCH --time=02:00:00
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --gres=gpu:1
#SBATCH --cpus-per-task=20
#SBATCH --output=logs/sims/%x_%j.out
#SBATCH --error=logs/sims/%x_%j.out

D=/gpfs/scratch/bsc32/bsc930186/agu_advances_2025
export SIM_NAME=dlwp_oceanforcing_33yr
export ATMOS_MODEL="$PWD/models/dlwp"
export OCEAN_MODEL="$PWD/models/ocean-forcing-model"
export OCEAN_GT_DATASET="${OCEAN_GT_DATASET:-$D/hpx64_1983-2017_3h_1varCoupledOcean-z1000-ws10-olr.zarr}"
export INIT="${INIT:-1984-01-01}"
export END="${END:-2017-01-01}"
export ATMOS_OUTPUT_FILENAME="atmos_dlwp_oceanforcing_33yr_init1984"
export OCEAN_OUTPUT_FILENAME="ocean_oceanforcing_dlwp_33yr_init1984"
export DEVICE_NUMBERS=0
bash testing/scripts/mn5/coupled_sim_common.sh
