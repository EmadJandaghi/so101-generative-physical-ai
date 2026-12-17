#!/bin/bash
#SBATCH --job-name=flux3_full
#SBATCH --partition=uri-gpu
#SBATCH --gres=gpu:h100:1
#SBATCH --cpus-per-task=8
#SBATCH --mem=64G
#SBATCH --time=12:00:00
#SBATCH --output=logs/flux3_%j.out

set -e

cd /work/pi_pstegagno_uri_edu/so101_flux3/lerobot

/work/pi_pstegagno_uri_edu/so101_flux3/env/bin/lerobot-train \
  --config_path=examples/flux3/so101_full.json
