# FLUX 3 Action: verified LoRA fine-tuning and dataset conversion

Original source and the full training log were supplied from Unity. Historical dataset conversion and preliminary experiment code are retained.

| File | Role |
| --- | --- |
| `convert_30hz.py` | Converts **only the first episode** of the original 50 Hz dataset to a 30 Hz test dataset (`dataset_30hz_test_v3`). |
| `convert_all_30hz.py` | Iterates through the **entire source dataset** and writes 30 Hz episodes (`dataset_30hz_full`). |
| `convert_all.sh` | Slurm CPU submission script that runs `convert_all_30hz.py` using the existing FLUX 3 Python environment. |
| `convert_test_unity.sh` | Previously recovered short-run conversion job referencing `convert_30hz.py`. |
| [`flux3_full.sh`](flux3_full.sh) | **Successful full training** Slurm job `2524025`, H100. |
| [`so101_full.json`](so101_full.json) | Full run configuration: 10K steps, LoRA rank 32, BF16, gradient accumulation 4, dataset local 30 Hz derivative. |
| [`flux3_offline_test.py`](flux3_offline_test.py) | Offline one-sample checkpoint inference probe, source included; this archive does not contain its execution log. |
| [`evidence/flux3_2524025.out`](evidence/flux3_2524025.out) | Original full-run log, including final evaluation loss `0.1147` and `End of training`. |

## What the converter does

- Reads Hugging Face dataset `Emadodin/so101_pickplace_manual_extra_v1`.
- Renames `observation.images.top` to `observation.images.scene` for the target schema, leaving `observation.images.wrist` unchanged.
- Creates a new dataset with `fps=30`, `robot_type=so101` and video encoding enabled.
- Selects source frames using the `round(j * 50 / 30)` index mapping, with output length approximately 30/50 of the original. **No interpolated observations or actions are generated.**
- Copies `observation.state`, `action`, and episode task text to each selected target frame.

## Known limits and checks before publication

1. **Full model training completion is verified** by the 10K-step log. This archive does not contain the conversion job log; the full 111-episode conversion was recorded in a separate Unity inventory, but do not treat this particular log as independent proof of conversion completeness.
2. The full converter's final `print("Original frames:", length)` reports **only the final episode's length**, not the original dataset total. The destination frame count uses `dst.num_frames`.
3. The scripts hard-code institution-specific workspace directories and assume existing LeRobot software and data access. Paths and package versions must be parameterized or documented for portability.
4. Nearest-index frame selection changes the data frequency without action interpolation; confirm that this is compatible with the actual FLUX 3 training pipeline and any action horizon/temporal semantics.
5. The **model training** was completed, as confirmed by the archived Slurm log; neither the training log nor offline probe source proves successful physical robot execution.

See `docs/unity_script_inventory.md` for experiment provenance.
