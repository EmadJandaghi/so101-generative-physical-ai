# Initial GitHub release inventory

- **Completed demonstrations:** 111 manual pick-and-place episodes, wrist and overhead cameras.
- **Completed policy runs:** ACT, SmolVLA, π₀.₅ training and reported physical tests.
- **Lighting experiments:** normal and low light, recorded videos pending upload.
- **Training commands:** original saved Unity ACT/π₀.₅ scripts; owner-confirmed reconstructed Vast.ai SmolVLA command.
- **Additional experiments:** short X-VLA and Diffusion job configurations; FLUX 3 30 Hz dataset conversion code.
- **Deployment:** Pi ROS 2 configs and read-only prediction client, adapted π₀.₅ ZMQ server.
- **Not yet verified:** ongoing policy jobs, a controlled comparative success-rate benchmark, all original environment revisions.

This release represents an *experimental code and documentation archive*, not a turnkey installer or a new foundational model.

## December 17, 2026: full Unity training artifacts recovered

- Diffusion Policy: original `diffusion_full.sh`, 30K-step final checkpoint and evaluation log (`2468062`).
- X-VLA: original `xvla_full.sh`, 10K-step final checkpoint and evaluation log (`2468063`).
- FLUX 3 Action: original `flux3_full.sh`, 10K-step LoRA configuration and evaluation log (`2524025`), plus offline test source.
- Full raw logs retained under `training/*/evidence/`; no checkpoints or dataset data were included.
- The previous entries above describe the **initial release**. This update establishes full model training completion, **not** new physical trial success rates.
