# Verified Unity full training runs: Diffusion Policy, X-VLA, FLUX 3 Action

**Evidence source:** Original Unity training scripts, FLUX 3 JSON config, and Slurm logs in owner-uploaded `so101_final_training_codes.tar.gz` (received 2026-12-17). The source files under `training/` and logs under `training/*/evidence/` are **byte-for-byte copies** of that export. No GPU training was rerun while preparing this GitHub update.

## Completed runs

| Policy | Job ID | GPU | Steps | Batch | Final logged `eval_loss` | Original source path relative to `/work/pi_pstegagno_uri_edu/` |
| --- | --- | --- | ---: | ---: | ---: | --- |
| Diffusion Policy | `2468062` | A100 | 30,000 | 2 | **0.0171** | `so101_diffusion/lerobot/diffusion_full.sh` |
| X-VLA | `2468063` | H100 | 10,000 | 1 | **0.0523** | `so101_xvla/lerobot/xvla_full.sh` |
| FLUX 3 Action | `2524025` | H100 | 10,000 | 2 | **0.1147** | `so101_flux3/lerobot/flux3_full.sh` |

The logs show the target final step, final evaluation entry, checkpoint save, and **`End of training`**. These values are losses on each model's own objective, **not comparable physical performance scores**. The scripts use a 0.1 dataset evaluation split, but split membership identity was not verified in this archive.

### Diffusion Policy

- Full script: [`../training/diffusion/diffusion_full.sh`](../training/diffusion/diffusion_full.sh)
- Original job log: [`../training/diffusion/evidence/diffusion_full_2468062.out`](../training/diffusion/evidence/diffusion_full_2468062.out)
- Dataset: [`Emadodin/so101_pickplace_manual_extra_v1`](https://huggingface.co/datasets/Emadodin/so101_pickplace_manual_extra_v1), 50 Hz original dataset.
- Final Unity checkpoint: `so101_diffusion/outputs/full/checkpoints/030000/pretrained_model`.
- Model setup: LeRobot diffusion policy; 30K steps, batch 2, evaluation every 500 steps, save every 5K.

### X-VLA

- Full script: [`../training/xvla/xvla_full.sh`](../training/xvla/xvla_full.sh)
- Original job log: [`../training/xvla/evidence/xvla_full_2468063.out`](../training/xvla/evidence/xvla_full_2468063.out)
- Pretrained starting point: `lerobot/xvla-base`, `bfloat16`, `action_mode=auto`, `num_image_views=3`.
- Training uses 50 Hz original dataset with `top` -> `image` and `wrist` -> `image2` key mapping.
- Final Unity checkpoint: `so101_xvla/outputs/full/checkpoints/010000/pretrained_model`.

### FLUX 3 Action

- Full script: [`../training/flux3/flux3_full.sh`](../training/flux3/flux3_full.sh)
- Original configuration: [`../training/flux3/so101_full.json`](../training/flux3/so101_full.json)
- Original job log: [`../training/flux3/evidence/flux3_2524025.out`](../training/flux3/evidence/flux3_2524025.out)
- Model initialized from `black-forest-labs/flux-3-action-so101`; configured for LoRA rank 32, alpha 32, BF16 mixed precision and 4-step gradient accumulation.
- Dataset is the locally converted **30 Hz** derivative under `so101_flux3/dataset_30hz_full`, not the raw 50 Hz folder. Original conversion scripts: [`../training/flux3/convert_all.sh`](../training/flux3/convert_all.sh) and [`../training/flux3/convert_all_30hz.py`](../training/flux3/convert_all_30hz.py).
- Final Unity checkpoint: `so101_flux3/outputs/full/checkpoints/010000/pretrained_model` (LoRA adapter).
- Offline checkpoint probe source: [`../training/flux3/flux3_offline_test.py`](../training/flux3/flux3_offline_test.py). This archive does **not** include the offline probe job log, so the source alone is not evidence of successful invocation. A separate past inventory recorded a finite `(1, 6)` action prediction.

## Limits, provenance, and safety

- All scripts preserve original Unity absolute paths. Do not rerun casually; scripts launch paid/allocated Slurm GPU jobs.
- Models/checkpoints, datasets, virtual environments, Hugging Face tokens, SSH keys, and other secrets are **not included**. No claim is made that final models have been uploaded to public Hugging Face repositories.
- Their LeRobot environments and source revisions matter: previous Unity inventory reported LeRobot 0.7.1, with Diffusion on commit `b13b952556c5` and X-VLA/FLUX 3 on `039e05183f38`. Those revisions were independently recorded earlier, not established from the present tarball.
- Real-world robot testing, grasp success rates, lighting robustness, action safety, and multi-run confidence intervals remain separate from the evidence shown here. Do not infer physical task success from decreasing loss.
- Before publishing, review the original Slurm logs for institution-specific path information. Original scripts and logs contain no obvious credential strings under the scan run for this package, but that is not a guarantee of absence.
