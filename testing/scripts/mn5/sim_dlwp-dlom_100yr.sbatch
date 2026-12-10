#!/bin/bash
# MareNostrum5 ACC (1 GPU) wrapper: 100-year free-running coupled simulation, DLWP + DLOM, initialized 1984-01-01
#   atmosphere: models/dlwp (trained)
#   ocean:      models/dlom (trained)
#   Needs a long walltime: time a 1-year run first.
# Submit from alogin (`ssh mn5`) with the repo root as working directory (pass --chdir=<repo>).
# Defaults below are the cheap debug settings (acc_debug, max 2h, ONE submitted job per user at a time).
# A short test:   sbatch --chdir=<repo> --export=ALL,END=1985-01-01 testing/scripts/mn5/sim_dlwp-dlom_100yr.sbatch
# The real run:   sbatch --chdir=<repo> --qos=acc_bsces --time=<HH:MM:SS> testing/scripts/mn5/sim_dlwp-dlom_100yr.sbatch
# Overridable (--export=ALL,VAR=...): INIT, END, OUTPUT_DIR, GPU_CHECK=1 (run real GPU ops before the sim),
# CHECK_ONLY=1. See coupled_sim_common.sh for data defaults (observation stores on MN5 scratch).

#SBATCH --job-name=dlwp_dlom_100yr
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
export SIM_NAME=dlwp_dlom_100yr
export ATMOS_MODEL="$PWD/models/dlwp"
export OCEAN_MODEL="$PWD/models/dlom"
export INIT="${INIT:-1984-01-01}"
export END="${END:-2084-01-01}"
export ATMOS_OUTPUT_FILENAME="atmos_dlwp_dlom_100yr_init1984"
export OCEAN_OUTPUT_FILENAME="ocean_dlwp_dlom_100yr_init1984"
export DEVICE_NUMBERS=0
bash testing/scripts/mn5/coupled_sim_common.sh
