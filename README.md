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

This tap installs [Beacon Firewall v0.19.4](https://github.com/thefrostdev/beacon/releases/tag/v0.19.4). The binaries in this release report the internal engine version `0.19.2` when you run `beacon-core --version`. Run `brew list --versions beacon` to see the installed Homebrew package version.

## Upgrade or uninstall

```bash
brew upgrade thefrostdev/tap/beacon
brew uninstall thefrostdev/tap/beacon
```

Beacon Firewall is 100% open source under the [GNU AGPL-3.0 licence](https://github.com/thefrostdev/beacon/blob/main/LICENSE). The full Rust engine and desktop app source are at [github.com/thefrostdev/beacon](https://github.com/thefrostdev/beacon). The wrapper scripts and templates in `integrations/` and `test-kit/` are separately licensed under the MIT License, and commercial licences are described in [LICENSE-COMMERCIAL.md](https://github.com/thefrostdev/beacon/blob/main/LICENSE-COMMERCIAL.md).
