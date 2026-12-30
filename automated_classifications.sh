#!/bin/bash
#SBATCH --job-name=classify
#SBATCH --time=6:00:00
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=2
#SBATCH --mem=32G
#SBATCH --account=st-toddwood-1
#SBATCH --output=logs/classify_%A_%a.out
#SBATCH --error=logs/classify_%A_%a.err

set -euo pipefail

# Load modules
module purge
module load gcc/9.4.0
module load matlab/R2024b

# Setup paths
REPO_DIR="/scratch/st-toddwood-1/$USER/Sockeye_Classification_September6_2026"
CODE_DIR="$REPO_DIR/Classification_September6_2026"
LOG_DIR="$REPO_DIR/logs"
INPUT_LIST="$REPO_DIR/components.txt"

# Create output directories
mkdir -p "$LOG_DIR"

# Get component corresponding to this array task
INPUT_FILE=$(sed -n "${SLURM_ARRAY_TASK_ID}p" "$INPUT_LIST")

if [[ -z "$INPUT_FILE" ]]; then
    echo "No input file found for task $SLURM_ARRAY_TASK_ID"
    exit 1
fi

if [[ ! -f "$INPUT_FILE" ]]; then
    echo "Input file does not exist: $INPUT_FILE"
    exit 1
fi

echo "======================================"
echo "Classification job"
echo "Task ID: $SLURM_ARRAY_TASK_ID"
echo "Input: $INPUT_FILE"
echo "Start: $(date)"
echo "======================================"

# MATLAB preferences directory
export MATLAB_PREFDIR="$SLURM_TMPDIR/matlab_prefs"
mkdir -p "$MATLAB_PREFDIR"

# Pass input filename to MATLAB
export CLASSIFY_INPUT="$INPUT_FILE"

# Move to code directory
cd "$CODE_DIR"

# Run MATLAB without GUI
matlab -batch "classify_components(getenv('CLASSIFY_INPUT'))"

echo "======================================"
echo "Classification completed"
echo "Input: $INPUT_FILE"
echo "End: $(date)"
echo "======================================"
