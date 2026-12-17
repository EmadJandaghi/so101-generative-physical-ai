# X-VLA: verified Unity full fine-tuning

- **Original full training script:** [`xvla_full.sh`](xvla_full.sh), copied without modification from `so101_xvla/lerobot/xvla_full.sh`.
- **Log:** [`evidence/xvla_full_2468063.out`](evidence/xvla_full_2468063.out), Slurm job `2468063`.
- **Dataset:** `Emadodin/so101_pickplace_manual_extra_v1`, with `dataset.eval_split=0.1`.
- **Compute:** H100, batch size 1, 10,000 optimization steps; initialized from `lerobot/xvla-base`.
- **Camera adaptation:** `observation.images.top` maps to `.image` and wrist maps to `.image2`; the script sets `--policy.action_mode=auto` and `--policy.num_image_views=3`.
- **Outcome:** The log reaches step 10,000, records evaluation loss `0.0523`, saves `outputs/full/checkpoints/010000/pretrained_model`, and reports `End of training`.
- **Historical smoke test:** [`xvla_test_unity.sh`](xvla_test_unity.sh), an earlier 100-step test, remains separate.

Three declared image views and the checkpoint's state dimensions require attention during real-hardware interfacing; this training script alone does not verify physical deployment. It uses cluster-specific paths.
