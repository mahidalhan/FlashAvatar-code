#!/bin/bash
# FlashAvatar Environment Setup Script (Pip Fallback)
# Use this if conda servers are experiencing issues

set -e  # Exit on error

echo "========================================"
echo "FlashAvatar Environment Setup (Pip Fallback)"
echo "========================================"

# Initialize conda
export PATH="$HOME/miniconda/bin:$PATH"
source $HOME/miniconda/etc/profile.d/conda.sh

# Activate environment
conda activate FlashAvatar

echo "Installing core dependencies with pip..."

# Install PyTorch and related packages
pip install torch==1.12.1 torchvision==0.13.1 torchaudio==0.12.1 --index-url https://download.pytorch.org/whl/cu116

# Install other Python dependencies from environment.yml
pip install scipy chumpy scikit-image opencv-python ninja lpips loguru tqdm plyfile

# Install PyTorch3D (this may take a while as it builds from source)
echo "Installing PyTorch3D (this may take several minutes)..."
pip install "git+https://github.com/facebookresearch/pytorch3d.git@stable"

# Install custom submodules
echo "Installing custom submodules..."
cd submodules/diff-gaussian-rasterization
pip install -e .
cd ../..

cd submodules/simple-knn
pip install -e .
cd ../..

echo "========================================"
echo "Setup complete!"
echo "========================================"
echo "To activate the environment, run:"
echo "  conda activate FlashAvatar"
echo ""
echo "To verify the installation, run:"
echo "  python -c 'import torch; print(torch.__version__); print(torch.cuda.is_available())'"
