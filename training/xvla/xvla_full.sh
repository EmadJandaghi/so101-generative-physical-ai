#!/bin/bash
#SBATCH --job-name=xvla_full
#SBATCH --partition=uri-gpu
#SBATCH --gres=gpu:h100:1
#SBATCH --cpus-per-task=8
#SBATCH --mem=64G
#SBATCH --time=12:00:00
#SBATCH --output=/work/pi_pstegagno_uri_edu/so101_xvla/lerobot/logs/xvla_full_%j.out

set -e
cd /work/pi_pstegagno_uri_edu/so101_xvla/lerobot

/work/pi_pstegagno_uri_edu/so101_xvla/env/bin/lerobot-train \
  --dataset.repo_id=Emadodin/so101_pickplace_manual_extra_v1 \
  --dataset.eval_split=0.1 \
  --policy.path=lerobot/xvla-base \
  --policy.dtype=bfloat16 \
  --policy.action_mode=auto \
  --policy.num_image_views=3 \
  --rename_map='{"observation.images.top":"observation.images.image","observation.images.wrist":"observation.images.image2"}' \
  --policy.device=cuda \
  --policy.push_to_hub=false \
  --steps=10000 \
  --batch_size=1 \
  --num_workers=2 \
  --eval_steps=500 \
  --save_freq=2000 \
  --log_freq=100 \
  --output_dir=/work/pi_pstegagno_uri_edu/so101_xvla/outputs/full
