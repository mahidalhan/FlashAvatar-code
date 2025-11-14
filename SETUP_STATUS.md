# FlashAvatar Environment Setup Status

## Current Progress

### Completed Steps

1. ✅ **Miniconda Installation**: Successfully installed Miniconda3 at `~/miniconda`
2. ✅ **Base Environment Created**: Created Python 3.7 conda environment named `FlashAvatar`
3. ✅ **Git Submodules Initialized**: Downloaded required submodules:
   - `diff-gaussian-rasterization` from graphdeco-inria
   - `simple-knn` from camenduru
4. ✅ **Setup Scripts Created**:
   - `setup.sh` - Main conda-based setup script
   - `setup_pip_fallback.sh` - Pip-based fallback for conda server issues

### In Progress

🔄 **Python Dependencies Installation**: Currently installing via pip:
- PyTorch 1.13.1 with CUDA 11 support
- torchvision 0.14.1
- scipy, scikit-image, opencv-python
- ninja, lpips, loguru, tqdm, plyfile
- And related dependencies

### Remaining Steps

- ⏳ Complete Python dependencies installation
- ⏳ Install custom submodules (diff-gaussian-rasterization, simple-knn)
- ⏳ Install PyTorch3D and its dependencies
- ⏳ Verify installation

## Known Issues

- **Conda Server Availability**: Anaconda.org servers experienced HTTP 503 errors during setup
- **Workaround Applied**: Using pip for package installation instead of conda

## How to Continue Setup

### Option 1: Wait for Background Installation
The pip installation is currently running in the background. Once complete, run:

```bash
# Activate environment
conda activate FlashAvatar

# Install custom submodules
cd submodules/diff-gaussian-rasterization
pip install -e .
cd ../..

cd submodules/simple-knn
pip install -e .
cd ../..

# Install PyTorch3D
pip install "git+https://github.com/facebookresearch/pytorch3d.git@stable"
```

### Option 2: Use Setup Scripts
When conda servers are available:

```bash
# Primary method (uses conda)
bash setup.sh

# Fallback method (uses pip)
bash setup_pip_fallback.sh
```

## Activation

To use the environment:

```bash
conda activate FlashAvatar
```

## Verification

After installation completes, verify with:

```bash
python -c "import torch; print(f'PyTorch: {torch.__version__}'); print(f'CUDA Available: {torch.cuda.is_available()}')"
```

## System Requirements

- Python 3.7
- CUDA 11.6 (for GPU support)
- Nvidia RTX 3090 (recommended)
