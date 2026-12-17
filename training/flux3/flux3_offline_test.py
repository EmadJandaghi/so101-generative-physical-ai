import torch
from lerobot.configs.policies import PreTrainedConfig
from lerobot.datasets.lerobot_dataset import LeRobotDataset
from lerobot.policies.factory import make_policy, make_pre_post_processors

ckpt = "/work/pi_pstegagno_uri_edu/so101_flux3/outputs/full/checkpoints/010000/pretrained_model"
root = "/work/pi_pstegagno_uri_edu/so101_flux3/dataset_30hz_full"

print("Loading dataset...", flush=True)
dataset = LeRobotDataset(
    repo_id="local/so101_flux3_30hz_test",
    root=root,
)

print("Loading FLUX 3 and LoRA adapter...", flush=True)
cfg = PreTrainedConfig.from_pretrained(ckpt)
cfg.pretrained_path = ckpt
cfg.device = "cuda"

policy = make_policy(cfg, ds_meta=dataset.meta)
preprocessor, postprocessor = make_pre_post_processors(
    cfg,
    pretrained_path=ckpt,
    dataset_stats=dataset.meta.stats,
    dataset_meta=dataset.meta,
)
policy.eval()

print("Running offline inference...", flush=True)

sample = dataset[0]
observation = {
    key: value
    for key, value in sample.items()
    if key.startswith("observation.") or key == "task"
}

with torch.inference_mode():
    batch = preprocessor(observation)
    action = policy.select_action(batch)
    action = postprocessor(action)

print("Predicted action:", action)
print("Action shape:", tuple(action.shape))
print("All values finite:", bool(torch.isfinite(action).all()))
print("Recorded action:", sample["action"])
print("OFFLINE TEST FINISHED")
