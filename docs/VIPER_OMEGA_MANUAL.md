# VIPER OMEGA RADAR — Operator's Manual & Master Tool List
**Viper Gearlabs // Nomad International**
Available on Gumroad (`https://nomadone.gumroad.com`) • Coming to Google Play Store

---

## 1. Core Feature Modules & Usage Examples

| Feature Module | Capability | Operational Usage Example |
| :--- | :--- | :--- |
| **Live 3D Mosaic Display (`3x3` / `4x4` / `8x8`)** | Renders tilted Esri 3D satellite, street, and topographic maps (`SAT+STREETS`, `STREET MAP`, `TOPO+STREETS`, `PURE SAT`) with `ORBIT:LIVE` rotation and variable zoom. | **Area Recon & Perimeter Sweep:** Switch to `8x8` + `SAT+STREETS (BEST)`, tap `SNAP LIVE GPS` to lock coordinates, and enable `ORBIT:LIVE` to inspect surrounding blips and POIs in 3D before moving through a sector. |
| **3D Dome & Satellite Beam Lock (`ISOLATE 3D`)** | Projects vertical 3D RF/node domes and orbital satellite beams across `3D US (Z4)` and `WORLD (Z2)` views with velocity, altitude, and inclination telemetry. | **Wide-Area Signal & Orbital Lock:** Select a target node or satellite pass (e.g., `LEO-KA-SAT` or gateway node), tap `ISOLATE 3D` to strip visual noise, and monitor bearing and elevation in real time. |
| **Live Voice AI & Tactical Captions (`GEMINI LIVE`)** | Hands-free live mic capture, waveform visualizer, custom tactical voices (`VIPER_TF2`, `SID_TITAN_AI`), and timestamped `CC LIVE CAPTIONS`. | **Eyes-Up Field Briefings:** Tap `VOICE TALK` while mobile to request a `SIGINT BRIEF`, trigger `SPEAK THREAT ID` on red flags, and review mitigation prompts in the live caption log without typing. |
| **Counter-Intel SIGINT & RF Thermal Heatmap (`OMNI FEED`)** | Aggregates tracked emitters, red-flag alerts, watchlists, and RF thermal heatmaps inside `SIGINT TARGETS` and `TERMUX FEED`. | **Anomaly Triage:** Open `OMNI FEED`, filter by `RED FLAGS`, inspect the `AI THREAT PROFILER & RF THERMAL HEATMAP` for peak spikes, and toggle `LOCK SCROLL` while auditing logs. |
| **Command Deck & Self-Heal Automation (`GROK.ME_DECK`)** | Bridges Android HUD controls with Termux/Linux automation (`masterscript.sh`, `vpr-core.sh`, `vpr-recon.sh`, `vpr-shield.sh`) plus `SELF-HEAL`, `INIT LOADER`, and `+ NEW MISSION`. | **Rapid Session Recovery:** Open `COMMAND`, tap `INIT LOADER` or `+ NEW MISSION` to start a clean operational profile, or hit `SELF-HEAL` to recover dropped sensor or GPS syncs. |
| **Overlay & Picture-in-Picture (`OVERLAY` / `PIP ON TOP`)** | Floats radar and voice telemetry over other Android apps for uninterrupted multitasking. | **Multi-App Workflow:** Enable `PIP ON TOP` before switching to Termux, navigation, or browser windows so live GPS lock and threat alerts stay visible. |

---

## 2. Master Tool List — Viper Gearlabs / Viper Omega Suite

### Android Tactical HUD & Situational Awareness
* **Viper Omega Radar (`com.viper.vipergearlab.viper`)** — Flagship Android tactical situational awareness suite combining 3D Esri satellite mosaics, RF/SIGINT feeds, Live Voice AI, and Termux command deck integration.
* **3D SAT MAP / Mosaic Radar (`3x3`, `4x4`, `8x8`)** — Multi-density 3D geospatial tile engine with `SAT+STREETS`, `TOPO+STREETS`, `PURE SAT`, and `ORBIT:LIVE` camera sweeps.
* **Portal Sensor & Device Sec** — Local device telemetry, RF/Bluetooth/Wi-Fi perimeter scanning, and shield posture monitoring (`INVINCIBLE 9/9`).
* **Omni Feed & Counter-Intel SIGINT Profiler** — Unified stream for `SIGINT TARGETS`, `TERMUX FEED`, `LIVE VOICE`, `OMNI CHAT`, `SQUAD`, and `RF THERMAL HEATMAP`.
* **Gemini Live Tactical Voice Engine (`VIPER_TF2` / `SID_TITAN_AI`)** — Bidirectional voice command and real-time threat captioning with `SPEAK THREAT ID` and `SIGINT BRIEF`.
* **4x4 Squads Coordinator** — Multi-operator squad tracking and shared node telemetry view.

### Termux, Linux & Automation CLI Toolchain
* **`masterscript.sh`** — Primary Viper-Omega orchestration deck for network diagnostics, device inspection, and module launch.
* **`vpr-core.sh`** — Core runtime initializer, process supervisor, and local loopback routing engine.
* **`vpr-recon.sh`** — Automated network/RF reconnaissance and telemetry collector feeding the HUD node tree.
* **`vpr-shield.sh`** — Defensive hardening, zero-trust firewall/permission enforcement (`umask 077`), and self-heal routines.
* **`vpr-vault.sh`** — Encrypted local credential, keystore, and SHA-256 manifest vault manager.
* **`viper_harmonic_node.py`** — Python node telemetry and alignment module (`~/N0m4dviper/modules/viper_harmonic_node.py`).
* **`viper_fix_all.sh`** — Automated Termux environment repair and dependency recovery script.
* **`viper_closeout_all`** — Consolidated release, vault verification, DNS/SSL audit, and storefront deployment runner.
* **`viper_domain_verify`** — Automated DNS A/CNAME/MX and HTTPS/SSL verification tool for `vipergearlab.com`.
* **`viper_pass_recover`** — Local vault scanner and Workspace admin recovery launcher.
* **`deploy_viper_omega.sh`** — Invincible one-shot publisher for web storefront, Operator's Manual, Play Store banner, and Gumroad release bundles.
* **Cross-Platform Installers (`install.sh`, `install.ps1`, `ViperGearLab-Setup.exe`)** — Multi-OS deployment utilities for Linux/Termux, PowerShell/Windows, and Gumroad Core/Ultra packages.

---

## 3. Quick-Reference Operating Procedure
1. **Acquire Lock:** Open `3x3 MOSAIC`, tap `SNAP LIVE GPS`, and confirm `PINPOINT_GPS` + `RADAR_DEVICE_SYNC` show locked in the console log.
2. **Set Layer & Scale:** Choose `SAT+STREETS (BEST)` for urban recon or `TOPO+STREETS` for elevation. Scale via `VAR ZOOM` (`1x`–`8x`), `3D US (Z4)`, or `WORLD (Z2)`.
3. **Engage Voice & Captions:** Tap `VOICE TALK` or `GEMINI LIVE`. Confirm audio with `TEST AUDIO`, enable `AUTO` captions, and use `SPEAK THREAT ID` for hands-free alerts.
4. **Triage & Self-Heal:** Inspect flagged emitters in `OMNI FEED` (`COUNTER-INTEL SIGINT`), then run `SELF-HEAL` or `masterscript.sh` if any feed stalls.
