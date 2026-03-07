# CC Patterns Repository - Setup Guide

## Purpose
Central git repository for CheckoutChamp patterns, examples, and training data. Sync between Mac Mini and MacBook Pro.

## Quick Start

### On Mac Mini (Current Location)
```bash
# Repository is already at:
/Users/igor/.openclaw/workspace/cc-patterns-repo

# View contents:
ls -la
```

### On MacBook Pro
```bash
# Clone from Mac Mini via SSH
cd ~
git clone igor@10.0.0.46:/Users/igor/.openclaw/workspace/cc-patterns-repo cc-patterns

# Or if SSH not working, copy via USB:
# 1. Copy repo to USB from Mac Mini
# 2. Plug USB into MacBook Pro
# 3. Copy from USB:
cp -r /Volumes/USB-DRIVE/cc-patterns-repo ~/cc-patterns
```

## Git Workflow

### Daily Use
```bash
# On either machine, before working:
cd ~/cc-patterns
git pull origin main

# After making changes:
git add .
git commit -m "Description of changes"
git push origin main

# On other machine, to get updates:
cd ~/cc-patterns
git pull origin main
```

### Setting Up Git Remote

#### Option 1: GitHub (Recommended)
```bash
# Create new repo on GitHub.com
# Then add remote:
cd ~/cc-patterns
git remote add origin https://github.com/yourusername/cc-patterns.git
git branch -M main
git push -u origin main
```

#### Option 2: Local Network (SSH)
```bash
# On Mac Mini, create bare repo:
cd ~
git clone --bare /Users/igor/.openclaw/workspace/cc-patterns-repo cc-patterns.git

# On MacBook Pro, clone:
git clone igor@10.0.0.46:/Users/igor/cc-patterns.git
```

#### Option 3: USB Drive
```bash
# Format USB drive as exFAT
# On Mac Mini:
cd /Volumes/USB-DRIVE
git init --bare cc-patterns.git

# Add as remote:
cd /Users/igor/.openclaw/workspace/cc-patterns-repo
git remote add usb file:///Volumes/USB-DRIVE/cc-patterns.git
git push usb main

# On MacBook Pro, clone from USB:
cd /Volumes/USB-DRIVE
git clone file:///Volumes/USB-DRIVE/cc-patterns.git ~/cc-patterns
```

## Using Patterns with Ollama

### Quick Test
```bash
# Run test script
cd ~/cc-patterns
./scripts/test-exact-pattern.sh
```

### Manual Testing
```bash
# Load pattern
PATTERN=$(cat patterns/bundle-selector.md | grep -A 20 "## Core Structure")

# Run Ollama with pattern
ollama run qwen2.5-coder:14b "You are a CheckoutChamp expert. Use this pattern:

$PATTERN

Generate HTML for: 'Buy 2 Get 1 Free', 3 packs, \$49.99, product ID: 47"
```

### Prompt Template
```
You are a CheckoutChamp page building expert. Use this EXACT pattern:

[PATTERN FROM patterns/ FILE]

Generate HTML for: [YOUR DESCRIPTION]

Include all required attributes and follow the pattern exactly.
```

## Repository Structure
```
cc-patterns-repo/
├── patterns/           # Individual pattern files
│   ├── bundle-selector.md
│   ├── variant-dropdowns.md
│   └── [more to come]
├── scripts/           # Automation scripts
│   ├── test-exact-pattern.sh
│   └── [more to come]
├── docs/             # Documentation
│   └── cc-pattern-library.md
├── examples/         # Complete examples
├── training-data/    # Fine-tuning examples
├── README.md
└── SETUP_GUIDE.md   (this file)
```

## Adding New Patterns

### 1. Create Pattern File
```bash
cd ~/cc-patterns
vim patterns/new-component.md
```

### 2. Follow Template
```markdown
# Component Name Pattern

## Structure
```html
<!-- HTML pattern here -->
```

## Required Attributes
| Attribute | Element | Value | Required |
|-----------|---------|-------|----------|

## Example
```html
<!-- Complete example -->
```

## LLM Prompt Template
```
[Prompt template for this pattern]
```
```

### 3. Commit and Push
```bash
git add patterns/new-component.md
git commit -m "Add: new-component pattern"
git push origin main
```

## Troubleshooting

### Git Issues
```bash
# Reset if something goes wrong
cd ~/cc-patterns
git fetch origin
git reset --hard origin/main

# Check status
git status
git log --oneline -5
```

### Ollama Issues
```bash
# Check Ollama is running
ollama list

# Test with simple prompt
ollama run qwen2.5-coder:14b "Hello"

# If model not found:
ollama pull qwen2.5-coder:14b
```

### File Sync Issues
```bash
# Manual sync if git not working
# On MacBook Pro:
scp -r igor@10.0.0.46:/Users/igor/.openclaw/workspace/cc-patterns-repo/* ~/cc-patterns/

# On Mac Mini:
scp -r ~/cc-patterns/* igor@10.0.0.46:/Users/igor/.openclaw/workspace/cc-patterns-repo/
```

## Best Practices

1. **Always pull before working**: `git pull origin main`
2. **Commit frequently**: Small, descriptive commits
3. **Test patterns**: Run test scripts after changes
4. **Document changes**: Update README or docs when adding patterns
5. **Backup regularly**: Push to GitHub for backup

## Next Steps

1. **Set up remote repository** (GitHub recommended)
2. **Clone on MacBook Pro**
3. **Test patterns** with real CC tasks
4. **Add more patterns** as discovered
5. **Create training data** for fine-tuning