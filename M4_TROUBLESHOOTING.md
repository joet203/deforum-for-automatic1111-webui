# M4 MacBook Air - ComfyUI Troubleshooting Guide

## 🔍 Common Issues and Solutions

### Issue 1: "Out of Memory" Error

**Symptoms:** Generation stops with error about insufficient memory

**Solutions (try in order):**

```bash
# Solution 1: Use more aggressive memory management
cd ~/AI/ComfyUI/ComfyUI
source venv/bin/activate
python main.py --force-fp16 --lowvram --normalvram

# Solution 2: Edit launch script to add more flags
nano launch_comfyui.sh
# Add: --reserve-vram 0.5 --disable-auto-tiling
```

**In ComfyUI Settings:**
- Reduce resolution: Use 512x512 instead of 768x768
- Reduce batch size: Use 1 instead of 4
- Reduce frames: Use 16-32 instead of 64+
- Close other apps to free unified memory

---

### Issue 2: Very Slow Generation

**Expected Times on M4:**
- 512x512 image: 30-60 seconds (normal)
- 768x768 image: 60-120 seconds (normal)
- 32-frame video: 5-10 minutes (normal)

**If slower than this:**

```bash
# Check if MPS is being used
python3 -c "import torch; print('MPS Available:', torch.backends.mps.is_available())"
# Should print: MPS Available: True

# If False, reinstall PyTorch:
pip uninstall torch torchvision torchaudio
pip install torch torchvision torchaudio
```

**Optimization tips:**
- Use `--force-fp16` flag (already in launch script)
- Use faster samplers: euler_a > DPM++ 2M
- Reduce steps: 15-20 instead of 30-40
- Reduce CFG scale: 6-7 instead of 8-10

---

### Issue 3: "MPS Backend Not Available" Error

**This means PyTorch can't access the M4 GPU.**

```bash
# Step 1: Check macOS version
sw_vers
# Should be macOS 13.0+ for best MPS support

# Step 2: Reinstall PyTorch
cd ~/AI/ComfyUI/ComfyUI
source venv/bin/activate
pip uninstall torch torchvision torchaudio
pip cache purge
pip install --upgrade pip
pip install torch torchvision torchaudio

# Step 3: Verify MPS
python3 -c "import torch; print(torch.backends.mps.is_available())"
```

---

### Issue 4: Black/Blank Images Generated

**Causes:** CFG too high, wrong settings, corrupted model

**Solutions:**

1. **Lower CFG Scale:**
   - Change from 7-8 to **5-6**
   - In KSampler node, adjust "cfg" value

2. **Check Model:**
   - Ensure model downloaded completely
   - Re-download if needed via Manager

3. **Adjust Sampler:**
   - Try different sampler: euler_a, dpm_2, or ddim
   - Increase steps to 25-30

4. **Check Prompt:**
   - Avoid extreme negative prompts
   - Simplify prompt to test

---

### Issue 5: ComfyUI Won't Launch

**Error: "Address already in use"**

```bash
# Kill existing ComfyUI process
pkill -f "python main.py"

# Or find and kill specific process
lsof -ti:8188 | xargs kill -9

# Then relaunch
./launch_comfyui.sh
```

**Error: "Module not found"**

```bash
# Reinstall requirements
cd ~/AI/ComfyUI/ComfyUI
source venv/bin/activate
pip install -r requirements.txt
```

---

### Issue 6: Video Has Noise/Artifacts

**Solutions:**

1. **Lower CFG Scale:**
   - AnimateDiff works better with CFG 5-6
   - Not 7-8 like static images

2. **Increase Steps:**
   - Try 25-30 steps instead of 15-20

3. **Better Motion Module:**
   - Download AnimateDiff v3 (newer)
   - Use mm_sd_v15_v3.ckpt instead of v2

4. **Add to Negative Prompt:**
   ```
   noise, artifacts, distorted, blurry, low quality,
   flickering, inconsistent, glitchy
   ```

5. **Use FreeNoise:**
   - In AnimateDiff-Evolved settings
   - Set noise_type to "FreeNoise"

---

### Issue 7: Models Won't Download

**Via ComfyUI Manager:**

1. Check internet connection
2. Try manual download:

```bash
cd ~/AI/ComfyUI/ComfyUI/models/checkpoints

# Download SD 3.5 Medium manually
wget https://huggingface.co/stabilityai/stable-diffusion-3.5-medium/resolve/main/sd3.5_medium.safetensors

# Or use curl
curl -L -o sd3.5_medium.safetensors \
  https://huggingface.co/stabilityai/stable-diffusion-3.5-medium/resolve/main/sd3.5_medium.safetensors
```

3. For large files, use Hugging Face CLI:

```bash
pip install huggingface-hub
huggingface-cli download stabilityai/stable-diffusion-3.5-medium \
  sd3.5_medium.safetensors \
  --local-dir ~/AI/ComfyUI/ComfyUI/models/checkpoints
```

---

### Issue 8: Custom Nodes Won't Install

**Via Manager:**

1. Click "Manager" → "Install Custom Nodes"
2. Search for node
3. If install fails, try manual:

```bash
cd ~/AI/ComfyUI/ComfyUI/custom_nodes

# Example: Install AnimateDiff-Evolved
git clone https://github.com/Kosinkadink/ComfyUI-AnimateDiff-Evolved

# Install node requirements
cd ComfyUI-AnimateDiff-Evolved
pip install -r requirements.txt

# Restart ComfyUI
```

---

### Issue 9: "No module named 'cv2'" Error

```bash
cd ~/AI/ComfyUI/ComfyUI
source venv/bin/activate
pip install opencv-python opencv-python-headless
```

---

### Issue 10: Flickering in Videos

**This is common with frame-by-frame generation.**

**Solutions:**

1. **Increase Context Length:**
   - Use AnimateDiff-Evolved
   - Set context_length to 16 or 24
   - Set context_overlap to 4 or 8

2. **Use Closed Loop:**
   - Enable "closed_loop" option
   - Makes video seamlessly loop

3. **Lower Denoise:**
   - In AnimateDiff sampler
   - Try 0.7-0.8 instead of 1.0

4. **Use Better Motion Module:**
   - AnimateDiff v3 has less flicker
   - Or try mm_sdxl motion module

---

## 🔬 Performance Benchmarks

**Expected Performance on M4 (16GB):**

| Task | Resolution | Time | Settings |
|------|-----------|------|----------|
| Single Image | 512x512 | 30-60s | SD3.5, 20 steps, euler_a |
| Single Image | 768x768 | 60-120s | SD3.5, 20 steps |
| AnimateDiff 32f | 512x512 | 5-8 min | SD3.5, 15 steps |
| AnimateDiff 64f | 512x512 | 10-15 min | SD3.5, 15 steps |
| LTX-Video 5s | 512x512 | 1-3 min | LTX 2B, 20 steps |

**Expected Performance on M4 (24GB):**

| Task | Resolution | Time | Settings |
|------|-----------|------|----------|
| Single Image | 768x768 | 45-90s | Flux Schnell, 20 steps |
| AnimateDiff 48f | 576x576 | 8-12 min | SD3.5, 20 steps |
| LTX-Video 5s | 768x432 | 2-4 min | LTX 2B, 20 steps |
| Mochi 5s | 480x480 | 10-15 min | Mochi GGUF Q4 |

If your times are **2x slower**, check:
- MPS is enabled
- Using --force-fp16 flag
- No other heavy apps running
- Sufficient free disk space (>20GB)

---

## 🆘 Getting Help

**If issues persist:**

1. **ComfyUI Discord:** https://discord.com/invite/comfyui
2. **ComfyUI GitHub Issues:** https://github.com/comfyanonymous/ComfyUI/issues
3. **Reddit:** r/comfyui
4. **Check logs:**
   ```bash
   # ComfyUI logs are in terminal where you launched it
   # Look for error messages in red
   ```

---

## 📊 System Monitoring

**Monitor M4 Performance:**

```bash
# Check CPU/GPU usage
sudo powermetrics --samplers cpu_power,gpu_power -i 1000

# Check memory usage
top -o MEM

# In Activity Monitor (GUI):
# Open Activity Monitor
# View → Window → GPU History
# Check if "ComfyUI" is using GPU
```

**Optimal performance signs:**
- ✅ Python process using 6-12GB RAM
- ✅ "GPU" shown in Activity Monitor for Python
- ✅ Fan spinning (thermal throttling is normal)
- ✅ Steady progress in ComfyUI (not frozen)

**Warning signs:**
- ⚠️ Memory pressure in "red" zone
- ⚠️ Swap used > 5GB
- ⚠️ Python process only using CPU (MPS not working)
- ⚠️ No progress for 5+ minutes

---

## 💡 Pro Tips for M4

### Memory Management:
```bash
# Before generating, close:
- Chrome/Safari tabs
- Other AI apps
- Video editing software
- Large IDEs

# Keep only:
- ComfyUI
- Browser (1-2 tabs)
- Terminal
```

### Speed Optimization:
```bash
# Add to launch script:
--preview-method latent2rgb  # Faster previews
--disable-cuda-malloc  # Not needed on Mac
--lowvram  # Aggressive memory management
```

### Quality Optimization:
```bash
# Optimal settings tested on M4:
Steps: 20-25 (sweet spot)
CFG: 6-7 (not too high)
Sampler: euler_a or dpm_2
Resolution: 512x512 or 576x576
```

---

## 🎯 Quick Diagnostics

Run this to check your setup:

```bash
cd ~/AI/ComfyUI/ComfyUI
source venv/bin/activate

python3 << 'DIAGNOSTICS'
import torch
import sys

print("🔍 ComfyUI M4 Diagnostics")
print("=" * 50)
print(f"Python version: {sys.version}")
print(f"PyTorch version: {torch.__version__}")
print(f"MPS Available: {torch.backends.mps.is_available()}")
print(f"MPS Built: {torch.backends.mps.is_built()}")

if torch.backends.mps.is_available():
    print("✅ M4 GPU acceleration ready!")
else:
    print("❌ MPS not available - using CPU only")
    print("   Reinstall PyTorch: pip install torch torchvision torchaudio")

print("=" * 50)
DIAGNOSTICS
```

Expected output:
```
🔍 ComfyUI M4 Diagnostics
==================================================
Python version: 3.11.x
PyTorch version: 2.x.x
MPS Available: True
MPS Built: True
✅ M4 GPU acceleration ready!
==================================================
```

---

**Still stuck? Ask me! I'm here to help! 🚀**
