# Generative Physical AI for SO-101 Robotics

**Generative robot policy learning, deployment, and real-world evaluation**

An ongoing independent experimental project investigating generative robot policies, Vision-Language-Action (VLA) models, and emerging world-action models on a physical SO-101 robot arm. The project builds on existing open-source robotics software while documenting original data collection, model training, deployment integration, and real-world testing.

> **Status (December 2026):** Six policies have completed training or fine-tuning, with verified Unity logs for ACT/π₀.₅ (earlier project records), Diffusion Policy, X-VLA, and FLUX 3 Action (logs included for the latter three), plus the previously documented SmolVLA run on Vast.ai. ACT, SmolVLA, and π₀.₅ have been physically tested; deployment and real-robot success for the newer three is not established by the training logs. The upstream architectures are credited to their authors.

## Project overview

| Aspect | Experiment |
| --- | --- |
| Robot | SO-101 leader and follower |
| Task | Pick a green cube and place it in a target zone |
| Training data | 111 manual demonstrations, including nine initial cube positions |
| Observations | Overhead and wrist camera images and six joint states |
| Software | ROS 2 Jazzy, Hugging Face LeRobot, Python/PyTorch |
| Compute | Raspberry Pi and remote GPUs, including URI Unity and Vast.ai |
| Physical evaluation | Normal and low-light conditions |

## Research questions

1. How do different generative action policies behave on the same physical manipulation task?
2. How does policy behavior change under different lighting conditions?
3. What compatibility, runtime, and execution challenges emerge on real hardware?
4. Can small, reproducible implementation or algorithm changes improve reliability?

## Policy progress

| Policy | Generative approach | Status |
| --- | --- | --- |
| ACT | Conditional VAE and action chunking | Trained; physically tested |
| SmolVLA | Flow matching | Trained; physically tested |
| π₀.₅ | Flow matching | Fine-tuned; physically tested |
| Diffusion Policy | Diffusion | **30K training complete** on A100; held-out loss logged; physical evaluation not established |
| X-VLA | VLA / generalist policy | **10K fine-tuning complete** on H100; held-out loss logged; physical evaluation not established by these logs |
| FLUX 3 Action | World-action modeling | **10K LoRA fine-tuning complete** on H100 using 30 Hz converted dataset; physical evaluation not established |
| VQ-BeT | Discrete action tokenization | Planned / studying |
| π₀-FAST | Tokenized actions | Planned / studying |
| NVIDIA GR00T | Robot foundation model / VLA | Planned |

The different policy categories overlap and are not a formal taxonomy. Model training, offline inference, real-robot movement, and successful pick-and-place are separate milestones. See [verified Unity full-run records](docs/verified_unity_training_runs.md).

## Actual platform workflow

The project began with Raspberry Pi/ROS 2 demonstration collection and **Vast.ai SmolVLA training**. Training later expanded onto **Unity HPC** for ACT 100K, π₀.₅ 10K, and further policy investigations. **Vast.ai was also used later for remote inference**, including SmolVLA and π₀.₅. ACT additionally has a documented Pi-CPU inference path. Training and deployment are separate stages and may use different machines.

The Construct's *PhysicalAI Robot Arm* course was the instructional reference; the recovered source/configurations and physical experiments are documented with provenance. See [experiment history](docs/workflow_history.md) and [policy-specific inference paths](deployment/inference_paths.md).

**SmolVLA command recovered:** The [Vast.ai 20K training command](training/smolvla/train_smolvla_vast.sh), with batch size 8, was recovered from our November 9 discussion and confirmed by the owner as correct. The original instance was destroyed, so this is a user-confirmed reconstruction, not an independently verified original shell script. The proposed Unity retraining example is labeled separately.

## Training dataset and checkpoints

**Dataset:** [SO-101 manual demonstrations, 111 episodes](https://huggingface.co/datasets/Emadodin/so101_pickplace_manual_extra_v1)

| Policy | Checkpoint |
| --- | --- |
| ACT, 20K steps | [Model](https://huggingface.co/Emadodin/act_so101_manual_v1) |
| ACT, 100K steps | [Model](https://huggingface.co/Emadodin/act_so101_manual_100k_unity) |
| SmolVLA, 20K steps | [Model](https://huggingface.co/Emadodin/smolvla_so101_manual_v1) |
| π₀.₅, 10K steps | [Model](https://huggingface.co/Emadodin/pi05_so101_manual_10k_unity) |

Some Hugging Face repositories may be private.

## Real-world robot experiments

All three initially trained policy families were run on the physical SO-101 under **normal light** and **low light**. Recorded videos can be used to illustrate behavior in both conditions.

| Policy | Normal light | Low light |
| --- | --- | --- |
| ACT | [Video to add](evaluation/videos.md) | [Video to add](evaluation/videos.md) |
| SmolVLA | [Video to add](evaluation/videos.md) | [Video to add](evaluation/videos.md) |
| π₀.₅ | [Video to add](evaluation/videos.md) | [Video to add](evaluation/videos.md) |

**Qualitative observations:** SmolVLA appeared to behave better than π₀.₅ in preliminary tests. π₀.₅ showed unnecessary actions and attempts to grasp a cube outside the intended workspace in some tests. These observations are not quantitative evidence of a generalized ranking. See [evaluation protocol](evaluation/README.md).

### Deployment work

The robot ran through a Raspberry Pi, ROS 2, and local or remote inference workflows. A custom ZMQ compatibility adapter allowed a LeRobot 0.7.0 π₀.₅ checkpoint to communicate with the existing physical SO-101 workflow where an older inference-server stack was incompatible. The recovered, adapted server source is included at [`deployment/pi05_zmq_adapter/`](deployment/pi05_zmq_adapter/); its origin and upstream license notices are documented. The export has not been retested on an active GPU.

### Verified Unity full training for three additional policies

The actual full-run source, configurations, and job logs are preserved for [Diffusion Policy](training/diffusion/README.md), [X-VLA](training/xvla/README.md), and [FLUX 3 Action](training/flux3/README.md). Diffusion completed 30K steps; X-VLA and FLUX 3 completed 10K steps each. The last recorded held-out evaluation losses were **0.0171**, **0.0523**, and **0.1147**, respectively. These losses measure different objectives and **must not be interpreted as a model ranking**. The FLUX 3 path uses a 30 Hz conversion of the original 50 Hz dataset and LoRA fine-tuning. Unity saved the final checkpoints locally; this repository does not contain model weights or assume public Hugging Face links for these three. See [run provenance and results](docs/verified_unity_training_runs.md).

## Repository organization

| Directory | Purpose |
| --- | --- |
| `configs/` | Actual recovered camera/calibration and dataset conversion YAML files |
| `upstream_reference/` | Original third-party ROS launch snapshots for provenance and compatibility |
| `data_collection/` | Dataset information and collection workflow |
| `training/` | Original Unity full-run scripts and logs for Diffusion, X-VLA, FLUX 3; ACT/π₀.₅ scripts; SmolVLA Vast.ai command; historical smoke tests |
| `deployment/` | Raspberry Pi deployment and π₀.₅ compatibility adapter |
| `evaluation/` | Video index, per-trial data template, protocol |
| `docs/` | Hardware, reproducibility, attribution and source provenance |
| `media/` | Selected original figures or media |
| `.github/` | Static checks for Python, shell, and YAML files |

**This repository includes actual recovered Raspberry Pi camera/calibration YAMLs, the 50 Hz dataset conversion YAML, one custom read-only π₀.₅ prediction client, and upstream ROS 2 launch-file snapshots.** Five earlier Unity job scripts were recovered; three additional successful full-training scripts, their job logs, and FLUX 3 training configuration were subsequently recovered from Unity in December 2026. The user-confirmed SmolVLA 20K Vast.ai training command is included under `training/smolvla/`; a separate *proposed* Unity retraining example remains labeled unverified. The recovered π₀.₅ adapter source is present. Saved scripts alone do not prove job completion. See [camera configuration](configs/raspberry_pi/README.md), [dataset conversion](configs/dataset/README.md), [inference diagnostic](deployment/raspberry_pi/README.md), [Unity script inventory](docs/unity_script_inventory.md), and [upstream code snapshots](upstream_reference/README.md), and [GitHub publishing steps](docs/github_publishing.md).

## Acknowledgments

This project was informed by **The Construct's PhysicalAI Robot Arm course**, using the SO-101 reference ROS 2 framework developed by **Dmitri Manajev** and the **Hugging Face LeRobot** ecosystem.

- [The Construct](https://www.theconstruct.ai/)
- [Original SO-101 ROS Physical AI repository](https://github.com/legalaspro/so101-ros-physical-ai)
- [Hugging Face LeRobot](https://github.com/huggingface/lerobot)

This is an independent project and not an official release by those organizations. More detail and code-redistribution cautions are in [attribution](docs/attribution.md).

## Physical Robot Demonstrations

| Data Collection via Teleoperation | Model Inference under Two Lighting Conditions |
|:---:|:---:|
| ![Data Collection](media/SO101_GitHub_Demo_2.gif) | ![Model Inference](media/SO101_GitHub_Demo.gif) |

## Roadmap

- [x] Collect 111 manual demonstrations
- [x] Train and test ACT, SmolVLA, and π₀.₅ on real hardware
- [x] Test normal and low-light conditions and record videos
- [x] Validate physical π₀.₅ inference using a custom compatibility adapter
- [x] Recover Unity ACT/π₀.₅ scripts, two short test scripts, and FLUX 3 conversion job
- [x] Recover π₀.₅ compatibility adapter and Raspberry Pi configuration files
- [x] Document the owner-confirmed SmolVLA training command and recover FLUX 3 conversion source
- [ ] Recover original GPU job logs, exact software revisions, and training metrics where available
- [ ] Publish representative videos and trial-by-trial evaluations
- [ ] Expand experiments to additional policy families
- [ ] Validate a focused improvement against an unchanged baseline

**License:** A repository-wide license for original contributions has not yet been selected. Existing third-party Apache-2.0 notices are preserved. [Review the license decision](LICENSE-DECISION.md) before publishing.

**Safe publication:** The recovered ZMQ server does not provide authentication or encryption. Do not expose it openly to the internet; use a secured network or tunnel. [Deployment notes](deployment/pi05_zmq_adapter/README.md).


