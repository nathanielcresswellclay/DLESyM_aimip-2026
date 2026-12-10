#!/bin/bash
# Shared job body for the gt/gt simulation wrappers (gt_simulation.sbatch = CPU/GPP,
# gt_simulation_acc.sbatch = GPU/ACC): sets the observation stores as ground truth, then runs the generic
# body in coupled_sim_common.sh (models default to the atmos/ocean forcing models).
set -euo pipefail
D=/gpfs/scratch/bsc32/bsc930186/agu_advances_2025
export ATMOS_GT_DATASET="${ATMOS_GT_DATASET:-$D/hpx64_1983-2017_3h_9varCoupledAtmos-sst.zarr}"
export OCEAN_GT_DATASET="${OCEAN_GT_DATASET:-$D/hpx64_1983-2017_3h_1varCoupledOcean-z1000-ws10-olr.zarr}"
export OUTPUT_DIR="${OUTPUT_DIR:-/gpfs/scratch/bsc32/bsc930186/gt_sim/${SLURM_JOB_ID}}"
exec bash testing/scripts/mn5/coupled_sim_common.sh
