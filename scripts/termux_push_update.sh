#!/data/data/com.termux/files/usr/bin/bash
set -euo pipefail

# ==============================================================================
# Bindas Flash - Termux Auto-Update & GitHub Push Script
# Repo: https://github.com/bbibhu5/Bindas-Flash
# Usage: ./termux_push_update.sh [path/to/Bindas-Flash-updated.zip]
# ==============================================================================

REPO_URL="https://github.com/bbibhu5/Bindas-Flash.git"
WORK_DIR="$HOME/Bindas-Flash"
ZIP_PATH="${1:-$HOME/storage/downloads/Bindas-Flash-updated.zip}"
TMP_EXTRACT="$HOME/.bindas_flash_tmp_extract"

BLUE='\033[1;34m'
PURPLE='\033[1;35m'
PINK='\033[1;95m'
GREEN='\033[1;32m'
YELLOW='\033[1;33m'
RED='\033[1;31m'
NC='\033[0m'

echo -e "${PURPLE}==================================================${NC}"
echo -e "${BLUE}  ⚡ Bindas Flash — Termux GitHub Push Helper${NC}"
echo -e "${PURPLE}==================================================${NC}"

# 1. Ensure required Termux packages are installed
for cmd in git unzip rsync; do
    if ! command -v "$cmd" >/dev/null 2>&1; then
        echo -e "${YELLOW}[*] Installing missing package: $cmd...${NC}"
        pkg install -y "$cmd"
    fi
done

# 2. Ensure storage permission if zip path points to ~/storage
if [[ "$ZIP_PATH" == *"/storage/"* ]] && [ ! -d "$HOME/storage" ]; then
    echo -e "${YELLOW}[*] Setting up Termux storage access...${NC}"
    termux-setup-storage
    sleep 2
fi

# 3. Verify ZIP file exists
if [ ! -f "$ZIP_PATH" ]; then
    echo -e "${RED}[✗] Update ZIP not found at: $ZIP_PATH${NC}"
    read -r -p "Enter full path to Bindas-Flash-updated.zip: " ZIP_PATH
    if [ ! -f "$ZIP_PATH" ]; then
        echo -e "${RED}[✗] Still not found. Exiting.${NC}"
        exit 1
    fi
fi

# 4. Clone or sync local repository
if [ ! -d "$WORK_DIR/.git" ]; then
    echo -e "${BLUE}[*] Cloning $REPO_URL into $WORK_DIR...${NC}"
    git clone "$REPO_URL" "$WORK_DIR"
else
    echo -e "${BLUE}[*] Syncing existing repo at $WORK_DIR...${NC}"
    cd "$WORK_DIR"
    git fetch origin main || true
    git checkout main || git checkout -b main
    git pull --rebase origin main || true
fi

# 5. Extract update ZIP cleanly into temp folder
echo -e "${BLUE}[*] Extracting $(basename "$ZIP_PATH")...${NC}"
rm -rf "$TMP_EXTRACT"
mkdir -p "$TMP_EXTRACT"
unzip -q -o "$ZIP_PATH" -d "$TMP_EXTRACT"

# Detect top-level folder inside ZIP (e.g., Bindas-Flash-main/)
SRC_DIR="$TMP_EXTRACT"
SUBDIR_COUNT=$(find "$TMP_EXTRACT" -mindepth 1 -maxdepth 1 -type d | wc -l)
FILE_COUNT=$(find "$TMP_EXTRACT" -mindepth 1 -maxdepth 1 -type f | wc -l)
if [ "$SUBDIR_COUNT" -eq 1 ] && [ "$FILE_COUNT" -eq 0 ]; then
    SRC_DIR=$(find "$TMP_EXTRACT" -mindepth 1 -maxdepth 1 -type d | head -n 1)
fi

# 6. Sync files into repo while preserving .git/
echo -e "${BLUE}[*] Applying updates to $WORK_DIR...${NC}"
rsync -a --delete --exclude='.git' "$SRC_DIR/" "$WORK_DIR/"
rm -rf "$TMP_EXTRACT"

cd "$WORK_DIR"
chmod +x gradlew 2>/dev/null || true
chmod +x scripts/termux_push_update.sh 2>/dev/null || true

# 7. Configure Git identity if not already set
if [ -z "$(git config user.name || true)" ]; then
    git config user.name "Bindas B"
fi
if [ -z "$(git config user.email || true)" ]; then
    git config user.email "bbibhu5@gmail.com"
fi

# 8. Show changed files
echo -e "\n${PINK}[*] Changes ready to push:${NC}"
git status -s

if [ -z "$(git status --porcelain)" ]; then
    echo -e "${YELLOW}[!] No changes detected. Everything is already up to date.${NC}"
    exit 0
fi

# 9. Commit & Push
DEFAULT_MSG="Update UI to Material 3 Expressive, enhance flash_all.bat/sh & Payload Dumper, refresh README"
read -r -p "Commit message [$DEFAULT_MSG]: " COMMIT_MSG
COMMIT_MSG="${COMMIT_MSG:-$DEFAULT_MSG}"

git add -A
git commit -m "$COMMIT_MSG"

# Optional GitHub PAT authentication helper
echo -e "\n${YELLOW}[?] If git asks for password, paste your GitHub Personal Access Token (PAT).${NC}"
echo -e "${YELLOW}    Tip: Run 'git config --global credential.helper store' once to save it.${NC}"

echo -e "${BLUE}[*] Pushing to origin main...${NC}"
git push origin main

# 10. Optional Release Tag to trigger GitHub Actions Release APK
DEFAULT_TAG="v2.8.0"
read -r -p "Create & push release tag to build APK on GitHub Actions? (y/N): " DO_TAG
if [[ "$DO_TAG" =~ ^[Yy]$ ]]; then
    read -r -p "Release tag [$DEFAULT_TAG]: " TAG_NAME
    TAG_NAME="${TAG_NAME:-$DEFAULT_TAG}"
    git tag -f "$TAG_NAME" -m "Bindas Flash $TAG_NAME"
    git push -f origin "$TAG_NAME"
    echo -e "${GREEN}[✓] Tag $TAG_NAME pushed! Check GitHub Actions for your signed APK.${NC}"
fi

echo -e "\n${GREEN}[✓] Done! View repo: https://github.com/bbibhu5/Bindas-Flash${NC}"
