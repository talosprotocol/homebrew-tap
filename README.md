# Talos Protocol Homebrew Tap

The official Homebrew tap for [Talos Protocol](https://talosprotocol.com) CLI tools, interactive monitoring dashboards, and autonomous agent services.

## Installation

Add this tap to your Homebrew installation:

```bash
brew tap talosprotocol/tap
```

## Available Formulae

| Formula | Description | Binary |
| :--- | :--- | :--- |
| **`talos`** | Core decentralized protocol CLI & node daemon | `talos`, `talos-server` |
| **`talos-tui`** | Terminal User Interface monitoring and control dashboard | `talos-tui` |
| **`talos-gateway`** | Unified LLM Inference & MCP Tool Gateway CLI | `talos-gateway` |
| **`talos-ucp`** | Universal Commerce Protocol (UCP) connector MCP server | `talos-ucp` |
| **`talos-sdk`** | Talos SDK CLI & protocol conformance test harness | `talos-sdk` |

### Installing Tools

Install any tool using standard Homebrew commands:

```bash
# Install core protocol client & server
brew install talos

# Install interactive terminal dashboard
brew install talos-tui

# Install AI Gateway CLI
brew install talos-gateway

# Install Universal Commerce Protocol connector
brew install talos-ucp

# Install SDK Conformance Suite
brew install talos-sdk
```

Or install directly in one step without explicitly tapping:

```bash
brew install talosprotocol/tap/talos
```

## Updating

To update all installed Talos Protocol tools to the latest release:

```bash
brew update
brew upgrade talos talos-tui talos-gateway talos-ucp talos-sdk
```

## Quick Start & Verification

### Core Protocol CLI (`talos`)

```bash
# View available commands
talos --help

# Start a local registry / protocol server
talos-server --port 8765

# Initialize wallet & identity
talos init
```

### Terminal Dashboard (`talos-tui`)

```bash
# Launch interactive TUI console
TALOS_TUI_ADMIN_SECRET=<your-admin-secret> talos-tui
```

### AI Gateway CLI (`talos-gateway`)

```bash
# Inspect AI Gateway configuration options
talos-gateway --help
```

### Conformance Harness (`talos-sdk`)

```bash
# Run SDK vector conformance tests
talos-sdk --vectors ./path/to/vectors.json
```

## Issues & Support

- Report issues with formulae or Homebrew installation in this repository: [talosprotocol/homebrew-tap/issues](https://github.com/talosprotocol/homebrew-tap/issues)
- For core protocol questions and documentation, visit [talosprotocol.com](https://talosprotocol.com) or [github.com/talosprotocol/talos](https://github.com/talosprotocol/talos).

## License

All formulae and code are distributed under the [Apache-2.0 License](LICENSE).
