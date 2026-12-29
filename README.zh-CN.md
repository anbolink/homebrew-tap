<div align="center">

# AnBoLink Homebrew Tap

**AnBoLink 零依赖 CLI 与 MCP 诊断工具官方 Homebrew Tap —— 打开终端一行命令测真假家宽、代理可用性、DNS 泄漏与 19 个海外 AI 平台解锁。**

<p>
  <img src="https://img.shields.io/badge/homebrew-tap-0581FA?style=flat-square&labelColor=0F172A" alt="Homebrew Tap" />
  <a href="https://www.npmjs.com/package/@anbowork/proxy-check-cli"><img src="https://img.shields.io/npm/v/@anbowork/proxy-check-cli?style=flat-square&color=0581FA&labelColor=0F172A" alt="npm version" /></a>
  <a href="https://hub.docker.com/r/anbohq/proxy-check-cli"><img src="https://img.shields.io/docker/v/anbohq/proxy-check-cli?sort=semver&style=flat-square&color=0581FA&labelColor=0F172A&label=docker" alt="Docker Hub" /></a>
  <img src="https://img.shields.io/badge/dependencies-0-0581FA?style=flat-square&labelColor=0F172A" alt="Zero Dependencies" />
  <img src="https://img.shields.io/badge/license-MIT-0581FA?style=flat-square&labelColor=0F172A" alt="MIT License" />
  <a href="https://mcptry.com/servers/io.github.anbolink/proxy-check-cli"><img src="https://mcptry.com/badge/io.github.anbolink/proxy-check-cli" alt="mcptry" /></a>
</p>

<p>
  <a href="https://github.com/anbolink/homebrew-tap/blob/main/README.md">English</a> ·
  <strong>简体中文</strong> ·
  <a href="https://www.anbolink.com/zh/tools/proxy-check-cli">在线工具页</a> ·
  <a href="https://github.com/anbolink/proxy-check-cli">源码仓库</a> ·
  <a href="https://www.npmjs.com/package/@anbowork/proxy-check-cli">npm</a> ·
  <a href="https://hub.docker.com/r/anbohq/proxy-check-cli">Docker Hub</a> ·
  <a href="https://www.anbolink.com/zh/proxy-ip">独享住宅 IP</a>
</p>

```bash
brew install anbolink/tap/proxy-check
```

<p>
  <img src="https://raw.githubusercontent.com/anbolink/proxy-check-cli/main/assets/demo.gif?v=5" alt="proxy-check-cli 本机家宽评级与 AI 解锁动态演示" width="860" />
</p>

</div>

> 账密仅在本地握手，绝不上传；终端与 JSON 输出一律脱敏为 `***`。

---

## 可用 Formula

| Formula | 版本 | 简介 | 安装命令 |
| :--- | :--- | :--- | :--- |
| **`proxy-check`** | `0.4.5` | 零依赖 CLI 与 stdio MCP Server：支持 SOCKS5/SOCKS4/HTTP/HTTPS 代理验证、真假家宽/原生 IP 评级与 19 个海外 AI 平台解锁检测 | `brew install anbolink/tap/proxy-check` |

## 可用 Cask（macOS 桌面端）

| Cask | 版本 | 简介 | 安装命令 |
| :--- | :--- | :--- | :--- |
| **`anbo`** | `1.1.122` | [Anbo VPN](https://www.anbolink.com/zh/download) macOS 官方桌面客户端（Apple 公证，支持 Apple Silicon 与 Intel）—— 独享 IP、ISP 家宽 IP、智能分流、TUN 模式与 HTTP/SOCKS5 代理 | `brew install --cask anbolink/tap/anbo` |

> 升级：`brew update && brew upgrade --cask anbolink/tap/anbo` · 官方下载页：[anbolink.com/zh/download](https://www.anbolink.com/zh/download) · [GitHub Releases](https://github.com/anbolink/releases)

---

## 为什么好用

<p align="center">
  <img src="https://raw.githubusercontent.com/anbolink/proxy-check-cli/main/assets/vs-mainstream.png?v=5" alt="proxy-check-cli 对比 curl、IP 检测站与 Python 脚本" width="860" />
</p>

- **真假家宽一眼看穿**：结合 ASN / ISP、rDNS 与 RIPEstat RIR 核验，区分原生住宅 IP 与机房托管 IP，输出 `S–D` 风险纯度评级。
- **AI 与流媒体全覆盖**：默认检测 OpenAI / Claude / Gemini / Grok (xAI) / Meta Muse / Cursor，加 `--ai all` 覆盖 **19 个主流海外 AI 平台**（含 `grok-web`、`muse-web`、`copilot`、`windsurf`、`mistral`、`openrouter`、`groq`、`cohere` 等），加 `--media` 同步测 Netflix / YouTube / Disney+ / TikTok / Spotify。
- **零依赖 · 纯本地脱敏**：无需额外依赖或登录网页，支持 Clash / v2rayN / Surge 本机端口扫描，所有代理账密仅在本地握手并自动脱敏为 `***`。

---

## 快速上手与详细示例

### 1. 测本机 IP、家宽评级与 AI 解锁

```bash
# 默认自检：出口 IP、住宅/家宽评级与核心 AI 平台解锁
proxy-check

# 截图发群：自动打码 IP 并隐藏 rDNS / 本地 DNS
proxy-check --share

# 一次性检测全部 19 个海外 AI 平台与流媒体解锁
proxy-check --ai all --media

# 绕过环境变量代理（HTTP_PROXY / ALL_PROXY）直连检测
proxy-check --direct
```

### 2. 扫本机代理客户端端口（Clash / v2rayN / sing-box / Surge）

```bash
proxy-check scan
```

### 3. 查任意 IP 或验证单条代理

```bash
# 深度核验任意 IPv4/IPv6 是否为原生住宅 IP
proxy-check 73.15.1.1 --deep

# 验证带鉴权的 SOCKS5 代理（账密仅本地握手，输出脱敏为 ***）
proxy-check socks5://user:pass@198.51.100.10:1080 --deep
```

### 4. 批量筛选真家宽并导出 CSV

<p align="center">
  <img src="https://raw.githubusercontent.com/anbolink/proxy-check-cli/main/assets/scan-demo.gif?v=5" alt="proxy-check-cli 批量筛选真家宽与 AI 解锁代理动态演示" width="860" />
</p>

```bash
# 从文件批量筛选并导出可用代理为 CSV
proxy-check -f proxies.txt \
  --only-home --only-native --clean-only --country US \
  --require-ai openai,claude --sort latency \
  --export-ok clean-us-home.csv --export-format csv

# 也支持管道直接传入
cat proxies.txt | proxy-check --only-residential --sort latency
```

---

## MCP Server 配置（Claude Desktop / Cursor / Windsurf / Claude Code）

Homebrew 会把 `proxy-check` 直接装进系统 `PATH`，MCP 客户端可直接启动，免去 `npx` 联网拉包延迟：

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

内置 5 个 MCP 工具：
- `check_ip` — 查询 IPv4/IPv6 的住宅 / 原生 / 风险与评级（不传 `ips` 自动查本机）
- `check_proxy` — 本地验证 SOCKS5/SOCKS4/HTTP/HTTPS 代理并自动脱敏输出
- `check_ai_access` — 探测 19 个主流海外 AI 平台连通与解锁情况
- `filter_proxies` — 按住宅 / 原生 / 风险分 / 国家 / 延迟与 AI 解锁批量筛选代理
- `scan_local_proxies` — 扫描本机 Clash / v2rayN / sing-box / Surge 端口并对比直连出口

---

## 升级与卸载

```bash
# 升级到最新版本
brew update && brew upgrade anbolink/tap/proxy-check

# 卸载 formula
brew uninstall proxy-check

# 移除 tap（可选）
brew untap anbolink/tap
```

---

## 其他安装方式与免登录网页工具

- **免安装 npx 运行**：`npx @anbowork/proxy-check-cli`
- **Docker 运行（`linux/amd64` + `linux/arm64`）**：`docker run --rm anbohq/proxy-check-cli`
- **源码仓库**：[github.com/anbolink/proxy-check-cli](https://github.com/anbolink/proxy-check-cli)

**免登录网页工具**：[命令行工具页](https://www.anbolink.com/zh/tools/proxy-check-cli) · [SOCKS5 检测](https://www.anbolink.com/zh/tools/socks5-proxy-test) · [HTTP 检测](https://www.anbolink.com/zh/tools/http-proxy-test) · [DNS 泄漏](https://www.anbolink.com/zh/tools/dns-leak) · [WebRTC 泄漏](https://www.anbolink.com/zh/tools/webrtc-leak) · [ASN 查询](https://www.anbolink.com/zh/tools/asn-lookup) · [独享住宅 IP](https://www.anbolink.com/zh/proxy-ip)

<div align="center">
  <a href="https://github.com/anbolink/proxy-check-cli/blob/main/LICENSE">MIT License</a> · Maintained for <a href="https://www.anbolink.com">AnBoLink</a>
</div>
