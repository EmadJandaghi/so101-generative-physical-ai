# Training and experiment scripts

The original Unity scripts in this repository were **recovered directly from Unity archives supplied by the project owner**. The original 100-step tests remain preserved and are distinct from verified full training jobs. Their original bytes have been preserved. See [`docs/unity_script_inventory.md`](../docs/unity_script_inventory.md) for the corresponding original Unity paths and detailed notes.

| Model / workflow | Actual recovered script | Status supported by the script |
| --- | --- | --- |
| ACT | [`act/train_act_unity.sh`](act/train_act_unity.sh) | Full training **configuration** for 100K steps on L40S |
| π₀.₅ | [`pi05/train_pi05_unity.sh`](pi05/train_pi05_unity.sh) | Full fine-tuning **configuration** for 10K steps on A100 |
| Diffusion | [`diffusion/diffusion_full.sh`](diffusion/diffusion_full.sh) + [log](diffusion/evidence/diffusion_full_2468062.out) | **30K steps completed**, job 2468062; earlier [100-step test](diffusion/diffusion_test_unity.sh) retained |
| X-VLA | [`xvla/xvla_full.sh`](xvla/xvla_full.sh) + [log](xvla/evidence/xvla_full_2468063.out) | **10K steps completed**, job 2468063; earlier [100-step test](xvla/xvla_test_unity.sh) retained |
| FLUX 3 Action | [`flux3/flux3_full.sh`](flux3/flux3_full.sh), [JSON](flux3/so101_full.json), [log](flux3/evidence/flux3_2524025.out) | **10K LoRA steps completed**, job 2524025; conversion scripts retained |

**Provenance:** Three December full training jobs have logs ending in `End of training` and final checkpoint save events; prior 100-step jobs are retained as historical tests. A saved shell file alone is not proof of successful execution. Compare Slurm job IDs/logs, output checkpoints, model revisions, and code/environment revisions before labeling any historical job as fully verified. The recovered paths are Unity-specific and not meant to work unchanged on another HPC cluster.

The [SmolVLA Vast.ai command](smolvla/train_smolvla_vast.sh) was recovered from our November 9 conversation and is **owner-confirmed as correct** for the 20K run. It is a reconstructed shell file, not a retrieved original script or independently verified GPU log. The later proposed Unity example is clearly isolated under `smolvla/unverified_examples/`.

Don't commit virtual environments, datasets, caches, or model weights to Git. Link to models and data on Hugging Face.

## Verified full-run results (2026-11-30 to 2026-12-02)

| Policy | GPU | Steps | Evaluation loss at final step | Final checkpoint on Unity |
| --- | --- | ---: | ---: | --- |
| Diffusion | A100 | 30,000 | 0.0171 | `so101_diffusion/outputs/full/checkpoints/030000/pretrained_model` |
| X-VLA | H100 | 10,000 | 0.0523 | `so101_xvla/outputs/full/checkpoints/010000/pretrained_model` |
| FLUX 3 Action | H100 | 10,000 | 0.1147 | `so101_flux3/outputs/full/checkpoints/010000/pretrained_model` |

No model weights are committed. The evaluation losses use different model-specific objectives and cannot rank physical manipulation performance. See [verified run details](../docs/verified_unity_training_runs.md).
