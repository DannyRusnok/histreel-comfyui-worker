# Thin custom worker-comfyui image for HistReel Wan renders.
# Adds ONLY: explicit volume model paths + VideoHelperSuite. Models stay on the
# network volume (nothing baked here) so the image is small and fast to push.
#
# Base = the same worker-comfyui the Hub deploys, WITHOUT baked models (-base tag).
# VERIFY the tag exists on Docker Hub (hub.docker.com/r/runpod/worker-comfyui/tags);
# match the version your endpoint reported ("ComfyUI 5.8.6" -> try 5.8.6-base).
FROM runpod/worker-comfyui:5.8.6-base

# 1) explicit model paths (fixes the flaky volume detection)
COPY extra_model_paths.yaml /comfyui/extra_model_paths.yaml

# 2) VideoHelperSuite (VHS_VideoCombine) — can't load from a volume, so bake it.
#    Optional: the render path also works via the core SaveAnimatedWEBP node.
RUN git clone --depth 1 https://github.com/Kosinkadink/ComfyUI-VideoHelperSuite \
      /comfyui/custom_nodes/ComfyUI-VideoHelperSuite \
 && pip install --no-cache-dir -r /comfyui/custom_nodes/ComfyUI-VideoHelperSuite/requirements.txt
