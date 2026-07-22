#!/bin/sh
set -eu

repo_root="$(cd "$(dirname "$0")/.." && pwd)"

# install.sh prompts on /dev/tty if ~/.brass exists; remove it first
# so the script never blocks in a non-interactive lifecycle command
rm -rf "$HOME/.brass"
curl -fsSL https://raw.githubusercontent.com/brass-cz/brass/refs/heads/main/scripts/install.sh | sh

export PATH="$HOME/.brass/bin:$PATH"

# make plain (non VS Code) shells work too
for rc in "$HOME/.bashrc" "$HOME/.zshrc"; do
    if [ -f "$rc" ] && ! grep -q '.brass/bin' "$rc"; then
        echo 'export PATH="$HOME/.brass/bin:$PATH"' >> "$rc"
    fi
done

# generate the starter package; skip on container rebuild
rm -rf "$repo_root/project"
(cd "$repo_root" && czpm new project)
