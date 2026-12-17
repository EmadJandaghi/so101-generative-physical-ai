# Diffusion Policy: verified Unity full training

- **Original full training script:** [`diffusion_full.sh`](diffusion_full.sh), copied without modification from `so101_diffusion/lerobot/diffusion_full.sh`.
- **Log:** [`evidence/diffusion_full_2468062.out`](evidence/diffusion_full_2468062.out), Slurm job `2468062`.
- **Dataset:** `Emadodin/so101_pickplace_manual_extra_v1`, with `dataset.eval_split=0.1`.
- **Compute:** A100, batch size 2, 30,000 optimization steps.
- **Outcome:** The log reaches step 30,000, records evaluation loss `0.0171`, saves `outputs/full/checkpoints/030000/pretrained_model`, and reports `End of training`.
- **Historical smoke test:** [`diffusion_test_unity.sh`](diffusion_test_unity.sh), an earlier 100-step test, remains separate.

The original script contains Unity-specific absolute paths. It is preserved as provenance, not a portable turnkey installer. The log confirms completed training, **not successful real-robot pick-and-place**.
