#!/usr/bin/env bash
set -Eeuo pipefail
umask 077

APP_DIR="${HOME}/ViperGearLabs"
BIN_DIR="${PREFIX:-${HOME}/.local}/bin"
GROK_URL="https://vipergearlab.grok.me"
SITE_URL="https://vipergearlab.com"

echo "============================================================"
echo " VIPER GEARLABS // STANDALONE LINUX, TERMUX & CHROMEOS SETUP"
echo "============================================================"

mkdir -p "${APP_DIR}" "${BIN_DIR}"
chmod 700 "${APP_DIR}"

if command -v curl >/dev/null 2>&1; then
  curl -fsSL "${SITE_URL}/docs/VIPER_OMEGA_MANUAL.md" -o "${APP_DIR}/VIPER_OMEGA_MANUAL.md" || true
  curl -fsSL "${SITE_URL}/docs/CHECKOUT_POLICY.md" -o "${APP_DIR}/CHECKOUT_POLICY.md" || true
fi

cat <<'LAUNCHER' > "${BIN_DIR}/viper-desktop"
#!/usr/bin/env bash
set -Eeuo pipefail
URL="https://vipergearlab.grok.me"
echo "Launching Viper Gearlabs Standalone Command Deck: ${URL}"
if command -v termux-open-url >/dev/null 2>&1; then
  termux-open-url "${URL}"
elif command -v xdg-open >/dev/null 2>&1; then
  xdg-open "${URL}" >/dev/null 2>&1 &
else
  echo "Open in browser: ${URL}"
fi
LAUNCHER
chmod 700 "${BIN_DIR}/viper-desktop"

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
echo "    Run:  viper-desktop"
echo "    Deck: ${GROK_URL}"
echo "    Site: ${SITE_URL}/viper-omega.html"
