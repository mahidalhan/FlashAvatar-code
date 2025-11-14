#!/bin/bash
# FlashAvatar Environment Setup Script
# This script sets up the conda environment for FlashAvatar

set -e  # Exit on error

echo "========================================"
echo "FlashAvatar Environment Setup"
echo "========================================"

# Initialize conda
export PATH="$HOME/miniconda/bin:$PATH"
source $HOME/miniconda/etc/profile.d/conda.sh

# Check if environment exists
if conda env list | grep -q "^FlashAvatar "; then
    echo "FlashAvatar environment already exists"
    conda activate FlashAvatar
else
    echo "Creating FlashAvatar environment..."
    conda env create --file environment.yml
    conda activate FlashAvatar
fi

echo "Environment activated: FlashAvatar"

# Install PyTorch3D dependencies
echo "Installing PyTorch3D dependencies..."
conda install -y -c fvcore -c iopath -c conda-forge fvcore iopath
conda install -y -c bottler nvidiacub
conda install -y pytorch3d -c pytorch3d

# Install custom submodules
echo "Installing custom submodules..."
cd submodules/diff-gaussian-rasterization
pip install .
cd ../..

cd submodules/simple-knn
pip install .
cd ../..

echo "========================================"
echo "Setup complete!"
echo "========================================"
echo "To activate the environment, run:"
echo "  conda activate FlashAvatar"
echo ""
echo "To verify the installation, run:"
echo "  python -c 'import torch; print(torch.__version__); print(torch.cuda.is_available())'"
