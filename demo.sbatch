#!/bin/bash
#SBATCH --job-name=torch-demo
#SBATCH --partition=gpu
#SBATCH --gres=gpu:1
#SBATCH --cpus-per-task=2
#SBATCH --mem=4G
#SBATCH --time=00:10:00
#SBATCH --output=%x-%j.out

# Submit from the repo directory, Slurm starts the job there
# --frozen: use the venv as built, don't re-resolve or download on the compute node
uv run --frozen torch-multiplatform-demo
