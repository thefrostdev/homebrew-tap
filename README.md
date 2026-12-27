# Beacon Firewall Homebrew Tap

Official Homebrew tap for [Beacon Firewall](https://beaconfirewall.com), a free offline firewall for AI agents and MCP tool calls.

## Install

macOS (Apple Silicon and Intel) and Linux (x86_64 and ARM64, using [Homebrew on Linux](https://docs.brew.sh/Homebrew-on-Linux)):

```bash
brew install thefrostdev/tap/beacon
```

This tap does not support Windows. For other downloads, see the [Beacon Firewall releases](https://github.com/thefrostdev/beacon/releases/latest).

## Use

This installs two commands:

- `beacon-core`: the command-line firewall. Run `beacon-core demo` to try it.
- `beacon-app`: the AI Kill Switch and desktop app.

Check the installed version:

```bash
beacon-core --version
```

## Upgrade or uninstall

```bash
brew upgrade thefrostdev/tap/beacon
brew uninstall thefrostdev/tap/beacon
```

The Beacon Firewall engine is free to use for individual developers. See the [Beacon Firewall License](https://github.com/thefrostdev/beacon/blob/main/LICENSE) for details.
