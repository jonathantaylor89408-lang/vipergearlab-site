#!/usr/bin/env bash
set -Eeuo pipefail
umask 077

APP_DIR="${HOME}/ViperGearLabs"
BIN_DIR="${PREFIX:-${HOME}/.local}/bin"
REPO_URL="https://github.com/jonathantaylor89408-lang/N0m4dviper.git"
GROK_URL="https://vipergearlab.grok.me"

echo "============================================================"
echo " VIPER GEARLABS // STANDALONE LINUX, TERMUX & CHROMEOS SETUP"
echo "============================================================"

mkdir -p "${APP_DIR}" "${BIN_DIR}"
chmod 700 "${APP_DIR}"

if command -v git >/dev/null 2>&1; then
  if [ -d "${APP_DIR}/N0m4dviper/.git" ]; then
    git -C "${APP_DIR}/N0m4dviper" pull --ff-only || true
  else
    git clone --depth 1 "${REPO_URL}" "${APP_DIR}/N0m4dviper"
  fi
else
  echo "[!] git is required. Install git and re-run this installer."
  exit 1
fi

cat <<EOF > "${BIN_DIR}/viper-desktop"
#!/usr/bin/env bash
set -Eeuo pipefail
URL="${GROK_URL}"
echo "Launching Viper Gearlabs Standalone Command Portal: \${URL}"
if command -v termux-open-url >/dev/null 2>&1; then
  termux-open-url "\${URL}"
elif command -v xdg-open >/dev/null 2>&1; then
  xdg-open "\${URL}" >/dev/null 2>&1 &
else
  echo "Open in browser: \${URL}"
fi
EOF
chmod 700 "${BIN_DIR}/viper-desktop"

# Desktop entry for Linux / ChromeOS Penguin app launcher
if [ -d "${HOME}/.local/share/applications" ] || [ -z "${TERMUX_VERSION:-}" ]; then
  mkdir -p "${HOME}/.local/share/applications"
  cat <<DESKTOP_EOF > "${HOME}/.local/share/applications/viper-omega.desktop"
[Desktop Entry]
Name=Viper Omega Radar
Comment=Viper Gearlabs Tactical Command & Grok.me Deck
Exec=${BIN_DIR}/viper-desktop
Terminal=false
Type=Application
Categories=Utility;Network;
DESKTOP_EOF
fi

echo "[✓] Standalone install complete."
echo "    Run: viper-desktop"
echo "    Web: https://vipergearlab.com/viper-omega.html"
echo "    Deck: ${GROK_URL}"
