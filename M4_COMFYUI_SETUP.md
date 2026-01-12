# 🍎 ComfyUI Setup for M4 MacBook Air - Complete Guide

## 📋 What You'll Get

After following this guide, you'll be able to:
- ✅ Generate trippy psychedelic images in 30-60 seconds
- ✅ Create animated videos with AnimateDiff
- ✅ Make audio-reactive music visualizations (24GB only)
- ✅ Experiment with AI art locally and for free!

---

## 🚀 STEP-BY-STEP INSTALLATION

### **Step 1: Download Installation Files** (2 min)

You have 3 files ready:
1. ✅ `install_comfyui_m4.sh` - Automated installation script
2. ✅ `M4_TROUBLESHOOTING.md` - Complete troubleshooting guide
3. ✅ `trippy_starter_workflow_m4.json` - Ready-to-use workflow

---

### **Step 2: Run Installation Script** (30-60 min)

Open **Terminal** on your Mac (Applications > Utilities > Terminal)

```bash
# Navigate to where you downloaded the files
cd ~/Downloads  # Or wherever the files are

# Make the script executable
chmod +x install_comfyui_m4.sh

# Run the installation
./install_comfyui_m4.sh
```

**What happens during installation:**
1. ✅ Installs Homebrew (if needed)
2. ✅ Installs Python 3.11, Git, Wget
3. ✅ Creates AI workspace at `~/AI/ComfyUI`
4. ✅ Clones ComfyUI repository
5. ✅ Sets up Python virtual environment
6. ✅ Installs PyTorch with MPS (M4 GPU acceleration)
7. ✅ Installs ComfyUI requirements
8. ✅ Installs ComfyUI Manager
9. ✅ Creates launch script

**Time:** 30-60 minutes (mostly downloading)

**What you'll see:**
```
🍎 ComfyUI Installation for M4 MacBook Air
===========================================

Step 1/8: Checking Homebrew...
✓ Homebrew already installed

Step 2/8: Installing dependencies...
...
Step 8/8: Installing ComfyUI Manager...

==========================================
✅ Installation Complete!
==========================================
```

---

### **Step 3: Launch ComfyUI** (2 min)

```bash
# Navigate to ComfyUI directory
cd ~/AI/ComfyUI/ComfyUI

# Launch ComfyUI
./launch_comfyui.sh
```

**What you'll see:**
```
🚀 Launching ComfyUI for M4 MacBook Air...
==========================================

Optimizations enabled:
  • FP16 (half precision) - 2x faster, 50% less memory
  • Low VRAM mode - aggressive memory management

ComfyUI will be available at: http://127.0.0.1:8188

Press Ctrl+C to stop

Total VRAM 12288 MB, total RAM 16384 MB
pytorch version: 2.x.x
Set vram state to: SHARED
Device: mps
VAE dtype: torch.float32
Using xformers cross attention
```

**Open your browser to:** http://127.0.0.1:8188

You should see the ComfyUI interface! 🎉

---

### **Step 4: Download Your First Model** (10-30 min)

In ComfyUI:

1. Click **"Manager"** button (bottom right corner)
2. Click **"Model Manager"**
3. In the search box, type: **"stable-diffusion-3.5-medium"**
4. Find "stabilityai/stable-diffusion-3.5-medium"
5. Click **"Install"**
6. Wait for download (~5GB, takes 10-30 minutes depending on internet)

**Alternative: Manual Download**

```bash
cd ~/AI/ComfyUI/ComfyUI/models/checkpoints

# Download using wget
wget https://huggingface.co/stabilityai/stable-diffusion-3.5-medium/resolve/main/sd3.5_medium.safetensors
```

---

### **Step 5: Generate Your First Trippy Image!** (1 min)

#### **Option A: Use Default Workflow** (Easiest)

In ComfyUI, you'll see nodes connected together. Find:

1. **"CLIPTextEncode (Prompt)"** node (the positive one)
   - Replace text with:
   ```
   psychedelic fractals, kaleidoscope patterns,
   vibrant iridescent colors, sacred geometry,
   DMT visuals, holographic, swirling vortex,
   cosmic energy, Alex Grey style
   ```

2. **"Empty Latent Image"** node
   - Set Width: **512**
   - Set Height: **512**

3. **"KSampler"** node
   - steps: **20**
   - cfg: **7**
   - sampler_name: **euler_a**

4. **"CheckpointLoaderSimple"** node
   - Select: **sd3.5_medium.safetensors**

5. Click **"Queue Prompt"** (right sidebar)

#### **Option B: Import Ready-Made Workflow**

1. In ComfyUI, click **"Load"** button
2. Navigate to where you saved `trippy_starter_workflow_m4.json`
3. Click **Open**
4. Click **"Queue Prompt"**

**Expected:** 30-60 seconds later, you'll see a trippy psychedelic image! 🎨

---

### **Step 6: Save Your Work**

Images are automatically saved to:
```
~/AI/ComfyUI/ComfyUI/output/
```

You can also right-click on the output image and select "Save image".

---

## 🎬 NEXT STEPS: Create Videos!

### **Install AnimateDiff** (10 min)

1. In ComfyUI, click **"Manager"**
2. Click **"Install Custom Nodes"**
3. Search for: **"ComfyUI-AnimateDiff-Evolved"**
4. Find by author **"Kosinkadink"**
5. Click **"Install"**
6. Click **"Restart"** when prompted

### **Download Motion Module** (5 min)

```bash
cd ~/AI/ComfyUI/ComfyUI/models/animatediff_models

# Download AnimateDiff motion module
wget https://huggingface.co/guoyww/animatediff/resolve/main/mm_sd_v15_v2.ckpt
```

Or via ComfyUI Manager:
1. **Manager** → **Model Manager**
2. Search: **"animatediff motion"**
3. Download: **mm_sd_v15_v2.ckpt**

### **Create Your First Video** (10 min generation)

Find AnimateDiff workflows:
1. **Manager** → **"Install Custom Nodes"**
2. Scroll to **"Workflows"** section
3. Search: **"animatediff basic"**
4. Download a workflow
5. Adjust settings for M4:
   - frames: **32** (2 seconds)
   - resolution: **512x512**
   - steps: **15-20**
6. Click **"Queue Prompt"**

**Expected:** 5-10 minutes for a 2-second trippy video!

---

## ⚙️ OPTIMAL SETTINGS REFERENCE

### **For 16GB M4 MacBook Air:**

| Setting | Value | Why |
|---------|-------|-----|
| Resolution | 512x512 | Perfect balance |
| Steps | 15-20 | Fast enough |
| CFG | 6-7 | Stable results |
| Sampler | euler_a | Fastest |
| Batch Size | 1 | Avoid OOM |
| Frames (video) | 32 | 2 seconds |

### **For 24GB M4 MacBook Air:**

| Setting | Value | Why |
|---------|-------|-----|
| Resolution | 576x576 or 768x432 | Better quality |
| Steps | 20-25 | More detailed |
| CFG | 7 | Good quality |
| Sampler | DPM++ 2M Karras | Better quality |
| Batch Size | 1-2 | Some headroom |
| Frames (video) | 48-64 | 3-4 seconds |

---

## 🎨 TRIPPY PROMPT FORMULAS

### **Fractal Journey:**
```
psychedelic fractal tunnel, infinite recursion, mandelbrot set,
vibrant rainbow colors, sacred geometry, kaleidoscope patterns,
morphing and flowing, holographic iridescent, DMT visuals,
Alex Grey style, cosmic energy
```

### **Liquid Light Show:**
```
liquid light show, flowing neon colors, abstract shapes morphing,
cosmic energy waves, plasma effects, aurora borealis,
chromatic aberration, glitch art, trippy and mesmerizing,
swirling vortex, infinite loop
```

### **Sacred Geometry:**
```
sacred geometry patterns, Metatron's cube, flower of life,
golden ratio spirals, vibrant colors, symmetrical mandala,
rotating and pulsing, spiritual mystical, intricate details,
holographic, iridescent, glowing
```

### **Psychedelic Nature:**
```
psychedelic mushroom forest, bioluminescent plants,
vibrant alien flora, swaying breathing trees, cosmic sky aurora,
flowing energy, magical atmosphere, dreamy surreal,
otherworldly landscape, morphing shapes
```

**Pro Tip:** Always add a negative prompt:
```
photorealistic, static, still, blurry, low quality,
noise, artifacts, boring, dull, grey
```

---

## 📊 PERFORMANCE EXPECTATIONS

### **16GB M4 MacBook Air:**

| Task | Settings | Time | Notes |
|------|----------|------|-------|
| Single Image | 512x512, 20 steps | 30-60s | Normal |
| Single Image | 768x768, 20 steps | 60-120s | Slower but works |
| Video (32 frames) | 512x512, 15 steps | 5-8 min | Good quality |
| Video (64 frames) | 512x512, 15 steps | 10-15 min | Longer video |

### **24GB M4 MacBook Air:**

| Task | Settings | Time | Notes |
|------|----------|------|-------|
| Single Image | 768x768, 25 steps | 45-90s | Better quality |
| Video (48 frames) | 576x576, 20 steps | 8-12 min | Great balance |
| Video (64 frames) | 576x576, 20 steps | 12-18 min | Longer, quality |
| Audio-Reactive | 512x512, 4s | 15-20 min | Music sync |

**Comparison:**
- M4 is ~3-5x slower than RTX 4090
- But totally usable and FREE!
- Perfect for learning and creative experimentation

---

## 🎯 COMMON WORKFLOWS

### **1. Basic Image Generation**
```
Checkpoint Loader → CLIP Encode (prompt) → KSampler → VAE Decode → Save
```

### **2. AnimateDiff Video**
```
Checkpoint → CLIP Encode → AnimateDiff Loader → AnimateDiff Sampler
→ VAE Decode → Video Combine → Save
```

### **3. Audio-Reactive (24GB only)**
```
Load Audio → Audio Analyzer → Map to Parameters → AnimateDiff with Modulation
→ Video Combine → Save
```

### **4. LTX-Video (Fastest!)**
```
Text Input → LTX-Video Encode → LTX-Video Sampler → Video Combine → Save
```

---

## 🆘 TROUBLESHOOTING

**See the complete guide:** `M4_TROUBLESHOOTING.md`

### **Quick Fixes:**

**Out of Memory?**
- Lower resolution to 512x512
- Reduce steps to 15
- Close other apps

**Too Slow?**
```bash
# Check MPS is working:
python3 -c "import torch; print(torch.backends.mps.is_available())"
# Should print: True
```

**Black Images?**
- Lower CFG to 5-6
- Try different sampler
- Check model loaded correctly

**Won't Launch?**
```bash
# Kill existing process
pkill -f "python main.py"
# Relaunch
./launch_comfyui.sh
```

---

## 📚 USEFUL RESOURCES

### **Download More Models:**
- [CivitAI](https://civitai.com) - LoRAs, workflows, models
- [Hugging Face](https://huggingface.co) - Official models
- ComfyUI Manager (built-in)

### **Learn More:**
- [ComfyUI Wiki](https://comfyui-wiki.com)
- [ComfyUI Examples](https://comfyanonymous.github.io/ComfyUI_examples/)
- [r/comfyui](https://reddit.com/r/comfyui) - Community

### **Get Help:**
- [ComfyUI Discord](https://discord.com/invite/comfyui)
- [GitHub Issues](https://github.com/comfyanonymous/ComfyUI/issues)

---

## 🎉 YOU'RE READY!

### **Quick Start Checklist:**

- [ ] Run installation script
- [ ] Launch ComfyUI
- [ ] Download SD 3.5 Medium model
- [ ] Generate first trippy image
- [ ] Install AnimateDiff
- [ ] Create first video
- [ ] Experiment with prompts
- [ ] Share your creations! 🎨

### **Launch Commands (Save These!):**

```bash
# Launch ComfyUI
cd ~/AI/ComfyUI/ComfyUI
./launch_comfyui.sh

# Then open browser to:
http://127.0.0.1:8188

# Stop ComfyUI:
# Press Ctrl+C in terminal
```

---

## 💡 PRO TIPS

1. **Save your workflows:** File → Save (as JSON)
2. **Experiment with seeds:** Change seed value for variations
3. **Use lower steps first:** Test with 10 steps, increase for final
4. **Batch prompts:** Queue multiple generations
5. **Learn keyboard shortcuts:** Space = Queue, Ctrl+Enter = Interrupt
6. **Join the community:** Share and get feedback!

---

## 🚀 WHAT'S NEXT?

### **Week 1: Master Basics**
- Generate 10+ trippy images
- Try different prompts and styles
- Learn the interface

### **Week 2: Videos**
- Install AnimateDiff
- Create 5+ short videos
- Experiment with motion

### **Week 3: Advanced**
- Try LoRAs for specific styles
- Experiment with ControlNet
- Create longer videos

### **Week 4: Audio-Reactive**
- Install audio nodes (if 24GB)
- Create music visualizations
- Sync videos to beats

---

**Enjoy creating trippy AI art on your M4! 🎨✨**

**Questions? Check `M4_TROUBLESHOOTING.md` or ask me!**
