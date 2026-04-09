# zpi releases

Pre-built binaries for [zpi](https://github.com/imdigitalashish/zpi-ltm-harness) — a memory-augmented coding agent with persistent learning across sessions.

## Install (macOS)

```bash
curl -fsSL https://raw.githubusercontent.com/imdigitalashish/zpi-releases/main/install.sh | bash
```

### Manual install

1. Download the archive for your architecture from [Releases](https://github.com/imdigitalashish/zpi-releases/releases/latest)
2. Extract and add to PATH:

```bash
mkdir -p ~/.zpi/bin
tar -xzf zpi-v*.tar.gz -C ~/.zpi/bin
echo 'export PATH="$HOME/.zpi/bin:$PATH"' >> ~/.zshrc
source ~/.zshrc
```

3. Verify: `zpi --version`

## Architectures

| Archive | macOS Architecture |
|---|---|
| `zpi-*-darwin-arm64.tar.gz` | Apple Silicon (M1/M2/M3/M4) |
| `zpi-*-darwin-x64.tar.gz` | Intel |
