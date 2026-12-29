<div align="center">

# AnBoLink Homebrew Tap

**Official Homebrew tap for AnBoLink zero-dependency CLI & MCP diagnostic tools — check residential IPs, proxies, DNS leaks & AI platform unlocks straight from your terminal.**

<p>
  <img src="https://img.shields.io/badge/homebrew-tap-0581FA?style=flat-square&labelColor=0F172A" alt="Homebrew Tap" />
  <a href="https://www.npmjs.com/package/@anbowork/proxy-check-cli"><img src="https://img.shields.io/npm/v/@anbowork/proxy-check-cli?style=flat-square&color=0581FA&labelColor=0F172A" alt="npm version" /></a>
  <a href="https://hub.docker.com/r/anbohq/proxy-check-cli"><img src="https://img.shields.io/docker/v/anbohq/proxy-check-cli?sort=semver&style=flat-square&color=0581FA&labelColor=0F172A&label=docker" alt="Docker Hub" /></a>
  <img src="https://img.shields.io/badge/dependencies-0-0581FA?style=flat-square&labelColor=0F172A" alt="Zero Dependencies" />
  <img src="https://img.shields.io/badge/license-MIT-0581FA?style=flat-square&labelColor=0F172A" alt="MIT License" />
  <a href="https://mcptry.com/servers/io.github.anbolink/proxy-check-cli"><img src="https://mcptry.com/badge/io.github.anbolink/proxy-check-cli" alt="mcptry" /></a>
</p>

<p>
  <strong>English</strong> ·
  <a href="https://github.com/anbolink/homebrew-tap/blob/main/README.zh-CN.md">简体中文</a> ·
  <a href="https://www.anbolink.com/tools/proxy-check-cli">Online Tool</a> ·
  <a href="https://github.com/anbolink/proxy-check-cli">Source Code</a> ·
  <a href="https://www.npmjs.com/package/@anbowork/proxy-check-cli">npm</a> ·
  <a href="https://hub.docker.com/r/anbohq/proxy-check-cli">Docker Hub</a> ·
  <a href="https://www.anbolink.com/proxy-ip">Residential IP</a>
</p>

```bash
brew install anbolink/tap/proxy-check
```

<p>
  <img src="https://raw.githubusercontent.com/anbolink/proxy-check-cli/main/assets/demo.gif?v=5" alt="proxy-check-cli interactive terminal demo" width="860" />
</p>

</div>

> Credentials never leave your machine. Passwords are always masked as `***` in terminal and JSON output.

---

## Available Formulae

| Formula | Version | Description | Install |
| :--- | :--- | :--- | :--- |
| **`proxy-check`** | `0.4.5` | Zero-dependency CLI & stdio MCP server for SOCKS5/SOCKS4/HTTP/HTTPS proxy verification, residential/ISP IP grading, and 19 AI platform unlock checks | `brew install anbolink/tap/proxy-check` |

## Available Casks (macOS Desktop)

| Cask | Version | Description | Install |
| :--- | :--- | :--- | :--- |
| **`anbo`** | `1.1.122` | Official [Anbo VPN](https://www.anbolink.com/download) macOS desktop client (Apple notarized, Apple Silicon & Intel) — Dedicated IP, ISP residential IP, smart routing, TUN mode, and HTTP/SOCKS5 proxy | `brew install --cask anbolink/tap/anbo` |

> Upgrade: `brew update && brew upgrade --cask anbolink/tap/anbo` · Direct downloads: [anbolink.com/download](https://www.anbolink.com/download) · [GitHub Releases](https://github.com/anbolink/releases)

---

## Why `proxy-check`

<p align="center">
  <img src="https://raw.githubusercontent.com/anbolink/proxy-check-cli/main/assets/vs-mainstream.png?v=5" alt="proxy-check-cli vs curl, IP checkers, and Python scripts" width="860" />
</p>

- **Spot real home broadband instantly** — Combines ASN/ISP, rDNS, and RIPEstat RIR checks to distinguish native residential IPs from hosting datacenters with an `S–D` purity grade.
- **AI & streaming unlocks in one pass** — Tests OpenAI, Claude, Gemini, Grok (xAI), Meta Muse, and Cursor by default; pass `--ai all` for **19 overseas AI platforms** (`grok-web`, `muse-web`, `copilot`, `windsurf`, `mistral`, `openrouter`, `groq`, `cohere`, etc.) or `--media` for Netflix, YouTube, Disney+, TikTok, and Spotify.
- **Zero deps · Local redaction** — No browser logins or extra packages. Scans local Clash / v2rayN / Surge ports and keeps proxy credentials strictly local, masked as `***`.

---

## Quick Start & Examples

### 1. Check your current IP, grade & AI unlocks

```bash
# Default check: egress IP, residential/ISP grade & core AI unlocks
proxy-check

# Mask IP & hide rDNS/local DNS for clean screenshot sharing
proxy-check --share

# Check all 19 AI platforms + streaming services
proxy-check --ai all --media

# Bypass environment proxy variables (HTTP_PROXY / ALL_PROXY)
proxy-check --direct
```

### 2. Scan local proxy client ports (Clash / v2rayN / sing-box / Surge)

```bash
proxy-check scan
```

### 3. Inspect any IP or verify a single proxy

```bash
# Check whether an IPv4/IPv6 address is residential or native
proxy-check 73.15.1.1 --deep

# Verify an authenticated SOCKS5 proxy (password stays local, printed as ***)
proxy-check socks5://user:pass@198.51.100.10:1080 --deep
```

### 4. Batch filter home broadband proxies & export CSV

<p align="center">
  <img src="https://raw.githubusercontent.com/anbolink/proxy-check-cli/main/assets/scan-demo.gif?v=5" alt="proxy-check-cli batch residential and AI filter demo" width="860" />
</p>

```bash
# Filter from a proxy list file and export passing proxies as CSV
proxy-check -f proxies.txt \
  --only-home --only-native --clean-only --country US \
  --require-ai openai,claude --sort latency \
  --export-ok clean-us-home.csv --export-format csv

# Or pipe directly from STDIN
cat proxies.txt | proxy-check --only-residential --sort latency
```

---

## MCP Server Setup (Claude Desktop / Cursor / Windsurf / Claude Code)

Because Homebrew installs `proxy-check` natively on your `PATH`, MCP clients can launch it directly with zero `npx` startup delay:

```json
{
  "mcpServers": {
    "proxy-check": {
      "command": "proxy-check",
      "args": ["mcp"]
    }
  }
}
```

Built-in MCP tools (5):
- `check_ip` — Inspect IPv4/IPv6 residential/native/risk status & grade (omit `ips` to check the current machine)
- `check_proxy` — Verify SOCKS5/SOCKS4/HTTP/HTTPS proxies locally with redacted output
- `check_ai_access` — Probe reachability across 19 AI platforms
- `filter_proxies` — Batch filter proxies by residential/native status, risk, country, latency, and AI access
- `scan_local_proxies` — Discover local Clash / v2rayN / sing-box / Surge ports vs direct egress

---

## Upgrade & Uninstall

```bash
# Upgrade to the latest version
brew update && brew upgrade anbolink/tap/proxy-check

# Uninstall formula
brew uninstall proxy-check

# Remove tap (optional)
brew untap anbolink/tap
```

---

## Other Install Options & Free Web Tools

- **Run via npx (no install)**: `npx @anbowork/proxy-check-cli`
- **Run via Docker (`linux/amd64` + `linux/arm64`)**: `docker run --rm anbohq/proxy-check-cli`
- **Source Repository**: [github.com/anbolink/proxy-check-cli](https://github.com/anbolink/proxy-check-cli)

**Free Browser Tools**: [CLI Tool Page](https://www.anbolink.com/tools/proxy-check-cli) · [SOCKS5 Checker](https://www.anbolink.com/tools/socks5-proxy-test) · [HTTP Checker](https://www.anbolink.com/tools/http-proxy-test) · [DNS Leak](https://www.anbolink.com/tools/dns-leak) · [WebRTC Leak](https://www.anbolink.com/tools/webrtc-leak) · [ASN Lookup](https://www.anbolink.com/tools/asn-lookup) · [Residential IP](https://www.anbolink.com/proxy-ip)

<div align="center">
  <a href="https://github.com/anbolink/proxy-check-cli/blob/main/LICENSE">MIT License</a> · Maintained for <a href="https://www.anbolink.com">AnBoLink</a>
</div>
