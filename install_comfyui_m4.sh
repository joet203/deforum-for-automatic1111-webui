#!/bin/bash
# ComfyUI Installation Script for M4 MacBook Air
# Created: 2026-01-12

set -e  # Exit on error

echo "🍎 ComfyUI Installation for M4 MacBook Air"
echo "==========================================="
echo ""

# Color codes for output
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Step 1: Check if Homebrew is installed
echo -e "${BLUE}Step 1/8: Checking Homebrew...${NC}"
if ! command -v brew &> /dev/null; then
    echo -e "${YELLOW}Homebrew not found. Installing Homebrew...${NC}"
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

    # Add Homebrew to PATH for Apple Silicon
    echo 'eval "$(/opt/homebrew/bin/brew shellenv)"' >> ~/.zprofile
    eval "$(/opt/homebrew/bin/brew shellenv)"
else
    echo -e "${GREEN}✓ Homebrew already installed${NC}"
fi

# Step 2: Install dependencies
echo ""
echo -e "${BLUE}Step 2/8: Installing dependencies (Python 3.11, Git, Wget)...${NC}"
brew install python@3.11 git wget

# Step 3: Create directory structure
echo ""
echo -e "${BLUE}Step 3/8: Creating AI workspace directory...${NC}"
mkdir -p ~/AI/ComfyUI
cd ~/AI/ComfyUI

# Step 4: Clone ComfyUI
echo ""
echo -e "${BLUE}Step 4/8: Cloning ComfyUI repository...${NC}"
if [ -d "ComfyUI" ]; then
    echo -e "${YELLOW}ComfyUI directory already exists. Skipping clone.${NC}"
    cd ComfyUI
else
    git clone https://github.com/comfyanonymous/ComfyUI
    cd ComfyUI
fi

# Step 5: Create virtual environment
echo ""
echo -e "${BLUE}Step 5/8: Creating Python virtual environment...${NC}"
if [ -d "venv" ]; then
    echo -e "${YELLOW}Virtual environment already exists. Skipping creation.${NC}"
else
    python3.11 -m venv venv
fi

# Activate virtual environment
source venv/bin/activate

# Step 6: Install PyTorch for Apple Silicon
echo ""
echo -e "${BLUE}Step 6/8: Installing PyTorch with MPS (Metal Performance Shaders) support...${NC}"
echo -e "${YELLOW}This may take 5-10 minutes...${NC}"
pip install --upgrade pip
pip install torch torchvision torchaudio

# Step 7: Install ComfyUI requirements
echo ""
echo -e "${BLUE}Step 7/8: Installing ComfyUI requirements...${NC}"
pip install -r requirements.txt
pip install opencv-python pillow

# Step 8: Install ComfyUI Manager
echo ""
echo -e "${BLUE}Step 8/8: Installing ComfyUI Manager...${NC}"
cd custom_nodes
if [ -d "ComfyUI-Manager" ]; then
    echo -e "${YELLOW}ComfyUI Manager already exists. Skipping.${NC}"
else
    git clone https://github.com/ltdrdata/ComfyUI-Manager
fi
cd ..

# Create launch script
echo ""
echo -e "${BLUE}Creating launch script...${NC}"
cat > launch_comfyui.sh << 'LAUNCH_SCRIPT'
#!/bin/bash
# ComfyUI Launch Script for M4 MacBook Air

cd ~/AI/ComfyUI/ComfyUI
source venv/bin/activate

echo "🚀 Launching ComfyUI for M4 MacBook Air..."
echo "=========================================="
echo ""
echo "Optimizations enabled:"
echo "  • FP16 (half precision) - 2x faster, 50% less memory"
echo "  • Low VRAM mode - aggressive memory management"
echo ""
echo "ComfyUI will be available at: http://127.0.0.1:8188"
echo ""
echo "Press Ctrl+C to stop"
echo ""

python main.py --force-fp16 --lowvram --preview-method auto
LAUNCH_SCRIPT

chmod +x launch_comfyui.sh

# Create quick start guide
cat > QUICK_START.md << 'QUICKSTART'
# ComfyUI Quick Start Guide for M4 MacBook Air

## 🚀 Launch ComfyUI

```bash
cd ~/AI/ComfyUI/ComfyUI
./launch_comfyui.sh
```

Then open your browser to: **http://127.0.0.1:8188**

## 📥 Download Your First Model

1. In ComfyUI, click the **"Manager"** button (bottom right)
2. Click **"Model Manager"**
3. Search for **"stable-diffusion-3.5-medium"**
4. Click **"Install"**
5. Wait for download to complete (~5GB, may take 10-30 min)

## 🎨 Generate Your First Trippy Image

1. In the default workflow, find the **"CLIP Text Encode (Prompt)"** node
2. Change the text to:
   ```
   psychedelic fractals, kaleidoscope patterns, vibrant iridescent colors,
   sacred geometry, DMT visuals, holographic, swirling vortex,
   cosmic energy, Alex Grey style
   ```
3. In the **"Empty Latent Image"** node, set:
   - Width: **512**
   - Height: **512**
4. In the **"KSampler"** node, set:
   - Steps: **20**
   - CFG: **7**
   - Sampler: **euler_a**
5. Click **"Queue Prompt"** (right sidebar)
6. Wait 30-60 seconds for your first trippy image! 🎉

## ⚙️ Optimal Settings for M4

### For 16GB M4 MacBook Air:
- Resolution: 512x512
- Steps: 15-20
- CFG: 6-7
- Sampler: euler_a

### For 24GB M4 MacBook Air:
- Resolution: 576x576 or 768x432
- Steps: 20-25
- CFG: 7
- Sampler: DPM++ 2M Karras

## 🎬 Next Steps: Create Videos

1. Install **AnimateDiff-Evolved** via Manager
2. Download **AnimateDiff motion module** (mm_sd_v15_v2)
3. Search for "AnimateDiff basic workflow" in Manager
4. Generate 2-second trippy animations!

## 🆘 Troubleshooting

**Out of Memory?**
- Lower resolution to 512x512
- Reduce steps to 15
- Close other apps

**Slow generation?**
- Use --force-fp16 flag (already enabled in launch script)
- Use euler_a sampler
- Reduce steps

**Black images?**
- Lower CFG to 5-6
- Try different sampler

## 📚 Resources

- ComfyUI Manager: Install nodes and models easily
- CivitAI: Download workflows and LoRAs
- ComfyUI Wiki: Detailed documentation

Enjoy creating trippy AI art! 🎨✨
QUICKSTART

# Print system information
echo ""
echo -e "${GREEN}=========================================="
echo "✅ Installation Complete!"
echo -e "==========================================${NC}"
echo ""
echo "📊 System Information:"
echo "   Location: ~/AI/ComfyUI/ComfyUI"
echo "   Python: $(python --version)"
echo "   PyTorch MPS: Enabled for M4"
echo ""
echo "🚀 To launch ComfyUI:"
echo -e "${YELLOW}   cd ~/AI/ComfyUI/ComfyUI${NC}"
echo -e "${YELLOW}   ./launch_comfyui.sh${NC}"
echo ""
echo "📖 Quick Start Guide: ~/AI/ComfyUI/ComfyUI/QUICK_START.md"
echo ""
echo "🎯 Next Steps:"
echo "   1. Launch ComfyUI with the command above"
echo "   2. Open http://127.0.0.1:8188 in your browser"
echo "   3. Download models via Manager → Model Manager"
echo "   4. Start creating trippy art!"
echo ""
echo -e "${GREEN}Happy creating! 🎨✨${NC}"
echo ""
