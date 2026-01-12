# 🎨 M4 ComfyUI Quick Reference Card

## 🚀 Launch Commands

```bash
# Start ComfyUI
cd ~/AI/ComfyUI/ComfyUI
./launch_comfyui.sh

# Open in browser:
http://127.0.0.1:8188

# Stop ComfyUI:
Ctrl+C
```

---

## ⚙️ Optimal Settings

### **16GB M4**
```
Resolution: 512x512
Steps: 15-20
CFG: 6-7
Sampler: euler_a
Frames: 32 (for video)
```

### **24GB M4**
```
Resolution: 576x576 or 768x432
Steps: 20-25
CFG: 7
Sampler: DPM++ 2M Karras
Frames: 48-64 (for video)
```

---

## 🎨 Trippy Prompt Template

```
[subject] psychedelic, [style: fractal/kaleidoscope/liquid],
vibrant iridescent colors, sacred geometry,
[motion: swirling/morphing/flowing], holographic,
cosmic energy, [artist: Alex Grey/Android Jones]

--neg
photorealistic, static, still, blurry, noise,
artifacts, low quality
```

---

## ⏱️ Expected Times (16GB M4)

| Task | Time |
|------|------|
| 512x512 image | 30-60s |
| 768x768 image | 60-120s |
| 32-frame video | 5-8 min |
| 64-frame video | 10-15 min |

---

## 🔧 Quick Fixes

**Out of Memory:**
- Lower to 512x512
- Reduce steps to 15
- Close other apps

**Too Slow:**
- Use euler_a sampler
- Reduce steps
- Lower CFG to 6

**Black Images:**
- Lower CFG to 5-6
- Check model loaded
- Try different sampler

**Won't Launch:**
```bash
pkill -f "python main.py"
./launch_comfyui.sh
```

---

## 📁 Important Paths

```
Models: ~/AI/ComfyUI/ComfyUI/models/checkpoints/
Output: ~/AI/ComfyUI/ComfyUI/output/
Workflows: Save anywhere (JSON files)
Custom Nodes: ~/AI/ComfyUI/ComfyUI/custom_nodes/
```

---

## ⌨️ Keyboard Shortcuts

| Key | Action |
|-----|--------|
| Space | Queue Prompt |
| Ctrl+Enter | Interrupt |
| Ctrl+Shift+D | Duplicate Node |
| Ctrl+M | Mute Node |
| Delete | Delete Node |

---

## 📊 Memory Usage Guide

| RAM | Max Resolution | Max Frames |
|-----|----------------|------------|
| 16GB | 576x576 | 48 |
| 24GB | 768x768 | 96 |

---

## 🎯 Best Models for M4

**For Images:**
1. SD 3.5 Medium (5GB)
2. Flux.1 Schnell (11GB)

**For Videos:**
1. LTX-Video 2B (4GB) ⭐
2. AnimateDiff v3 (1.7GB)
3. Mochi GGUF Q4 (8GB)

---

## 🆘 Check MPS Working

```bash
cd ~/AI/ComfyUI/ComfyUI
source venv/bin/activate
python3 -c "import torch; print('MPS:', torch.backends.mps.is_available())"
```

Should print: `MPS: True`

---

## 💡 Pro Tips

1. Test with 10 steps first
2. Save workflows you like
3. Use "randomize" seed for variety
4. Lower CFG = more creative
5. Higher CFG = more accurate
6. Close Chrome to free RAM

---

## 📚 Quick Links

- Manager: Bottom right button
- Model Manager: Manager → Model Manager
- Install Nodes: Manager → Install Custom Nodes
- Workflows: Load/Save in top menu

---

**Keep this open while working! 🎨**
