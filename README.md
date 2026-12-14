# torch-multiplatform-demo

Demo of a torch project that runs with acceleration on Linux w/Nvidia and MacOS w/MPS.

The packages are defined in pyproject.toml, there are rules to install the correct packages for each platform.

## Setup

Install uv, this is my preferred tool to manage Python environments and packages.

If you use anaconda, deactivate it with `conda deactivate` before doing anything in this repo, conda is it's own environment manager and will conflict with uv.

```bash
curl -LsSf https://astral.sh/uv/install.sh | sh
```

Create venv and install requirements per pyproject.toml/uv.lock.

```bash
uv venv
source .venv/bin/activate
uv sync
```

## Run

Source the virtual environment if it's not already activated.

```bash
source .venv/bin/activate
```

Run the demo.

```bash
torch-multiplatform-demo
```

## Run on Slurm

Home directories are shared across the cluster, so set up once on the controller (see Setup above) and the venv works on every node.

Interactive test on a GPU node:

```bash
srun -p gpu --gres=gpu:1 uv run --frozen torch-multiplatform-demo
```

Batch job, output goes to `torch-demo-<jobid>.out` in the current directory:

```bash
sbatch demo.sbatch
squeue --me
```

Use `-p cpu` and drop `--gres` to run on CPU only nodes. The Linux wheels are built for CUDA 13.2, so the node's driver (`nvidia-smi`, top right) must support 13.2 or newer.

## Upgrade Dependencies

To upgrade the dependencies, within the constraints in pyproject.toml (and thus update uv.lock) run the following command:

```bash
uv sync --upgrade
```
