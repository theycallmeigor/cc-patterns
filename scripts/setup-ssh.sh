#!/bin/bash
# SSH Setup Script for CC Patterns Repo
# Run this on MacBook Pro to configure SSH access to Mac Mini

set -e

MAC_MINI_USER="igor"
MAC_MINI_IP="10.0.0.46"
MAC_MINI_REPO="/Users/igor/.openclaw/workspace/cc-patterns-repo"
LOCAL_REPO="$HOME/cc-patterns"
SSH_KEY="$HOME/.ssh/id_ed25519_ccpatterns"

echo "=== CC Patterns SSH Setup ==="
echo ""

# Step 1: Generate SSH key if it doesn't exist
if [ ! -f "$SSH_KEY" ]; then
    echo "[1/4] Generating SSH key..."
    ssh-keygen -t ed25519 -f "$SSH_KEY" -C "cc-patterns-macbook" -N ""
    echo "      SSH key created: $SSH_KEY"
else
    echo "[1/4] SSH key already exists: $SSH_KEY"
fi

# Step 2: Configure SSH to use the key for Mac Mini
SSH_CONFIG="$HOME/.ssh/config"
if ! grep -q "Host mac-mini-ccpatterns" "$SSH_CONFIG" 2>/dev/null; then
    echo "[2/4] Adding Mac Mini to SSH config..."
    cat >> "$SSH_CONFIG" <<EOF

# CC Patterns Mac Mini
Host mac-mini-ccpatterns
    HostName $MAC_MINI_IP
    User $MAC_MINI_USER
    IdentityFile $SSH_KEY
    ServerAliveInterval 60
EOF
    chmod 600 "$SSH_CONFIG"
    echo "      SSH config updated"
else
    echo "[2/4] Mac Mini already in SSH config"
fi

# Step 3: Copy SSH public key to Mac Mini
echo "[3/4] Copying SSH key to Mac Mini ($MAC_MINI_USER@$MAC_MINI_IP)..."
echo "      You will be prompted for your Mac Mini password once."
ssh-copy-id -i "${SSH_KEY}.pub" "$MAC_MINI_USER@$MAC_MINI_IP"
echo "      SSH key installed on Mac Mini"

# Step 4: Clone or update repo
echo "[4/4] Setting up local repository..."
if [ -d "$LOCAL_REPO/.git" ]; then
    echo "      Repository already exists at $LOCAL_REPO"
    echo "      Updating remote to use SSH..."
    cd "$LOCAL_REPO"
    git remote set-url origin "mac-mini-ccpatterns:$MAC_MINI_REPO"
    echo "      Pulling latest changes..."
    git pull origin main
else
    echo "      Cloning from Mac Mini via SSH..."
    git clone "$MAC_MINI_USER@$MAC_MINI_IP:$MAC_MINI_REPO" "$LOCAL_REPO"
    cd "$LOCAL_REPO"
    git remote set-url origin "mac-mini-ccpatterns:$MAC_MINI_REPO"
fi

echo ""
echo "=== Setup Complete! ==="
echo ""
echo "Test SSH connection:    ssh mac-mini-ccpatterns"
echo "Pull updates:           cd $LOCAL_REPO && git pull origin main"
echo "Push changes:           cd $LOCAL_REPO && git push origin main"
echo ""
echo "Quick pattern test:     $LOCAL_REPO/scripts/quick-test-macbook.sh"
