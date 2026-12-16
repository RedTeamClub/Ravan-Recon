#!/usr/bin/env bash
set -euo pipefail

TOOLS_DIR="${HOME}/tools"
mkdir -p "${TOOLS_DIR}"

echo "[*] Updating apt packages..."
sudo apt-get update -y

echo "[*] Installing system dependencies..."
sudo apt-get install -y \
  libcurl4-openssl-dev libssl-dev jq ruby-full libxml2 libxml2-dev \
  libxslt1-dev ruby-dev build-essential libgmp-dev zlib1g-dev \
  libffi-dev libldns-dev python3-pip python3-venv python3-dnspython \
  git rename findutils golang-go awscli

export GOPATH="${GOPATH:-${HOME}/go}"
export PATH="${GOPATH}/bin:/usr/local/go/bin:${PATH}"

clone_or_update() {
  local repo_url="$1"
  local target_dir="${TOOLS_DIR}/$(basename "${repo_url}" .git)"
  if [[ -d "${target_dir}/.git" ]]; then
    echo "[*] Updating $(basename "${target_dir}")..."
    git -C "${target_dir}" pull --ff-only || true
  else
    echo "[*] Cloning $(basename "${target_dir}")..."
    git clone --depth 1 "${repo_url}" "${target_dir}"
  fi
}

echo "[*] Installing Go-based recon tools..."
go install github.com/tomnomnom/httprobe@latest || true
go install github.com/tomnomnom/waybackurls@latest || true
go install github.com/tomnomnom/unfurl@latest || true

echo "[*] Installing Python & recon repositories into ${TOOLS_DIR}..."
clone_or_update "https://github.com/maurosoria/dirsearch.git"
clone_or_update "https://github.com/aboul3la/Sublist3r.git"
clone_or_update "https://github.com/sqlmapproject/sqlmap.git"
clone_or_update "https://github.com/blechschmidt/massdns.git"
clone_or_update "https://github.com/danielmiessler/SecLists.git"

echo "[+] Ravan-Recon setup complete. Tools installed in ${TOOLS_DIR}."
