#!/bin/bash
#SBATCH --job-name=diffusion_full
#SBATCH --partition=uri-gpu
#SBATCH --gres=gpu:a100:1
#SBATCH --cpus-per-task=8
#SBATCH --mem=64G
#SBATCH --time=12:00:00
#SBATCH --output=/work/pi_pstegagno_uri_edu/so101_diffusion/lerobot/logs/diffusion_full_%j.out

set -e
cd /work/pi_pstegagno_uri_edu/so101_diffusion/lerobot

/work/pi_pstegagno_uri_edu/so101_diffusion/env/bin/lerobot-train \
  --dataset.repo_id=Emadodin/so101_pickplace_manual_extra_v1 \
  --dataset.eval_split=0.1 \
  --policy.type=diffusion \
  --policy.device=cuda \
  --policy.push_to_hub=false \
  --steps=30000 \
  --batch_size=2 \
  --num_workers=2 \
  --eval_steps=500 \
  --save_freq=5000 \
  --log_freq=100 \
  --output_dir=/work/pi_pstegagno_uri_edu/so101_diffusion/outputs/full
