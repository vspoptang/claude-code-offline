# Claude Code Offline Installer

Claude Code 2.1.177 offline installer for macOS (darwin-x64).

## Quick Install

```bash
git clone https://github.com/vspoptang/claude-code-offline.git
cd claude-code-offline
bash install.sh
```

## Manual Download

Download `claude-code-2.1.177.tgz` from [Releases](https://github.com/vspoptang/claude-code-offline/releases) and run:

```bash
bash install.sh
```

## Contents

| File | Description |
|------|-------------|
| `packages/claude-code-2.1.177.tgz` | Full npm package including native binary (228MB Mach-O x86_64) |
| `install.sh` | Automated install script |

## Requirements

- macOS on Intel (x86_64)
- Node.js and npm installed

## Install Script

The script will:
1. Detect npm global prefix
2. Extract packages to node_modules
3. Create bin symlink
4. Run postinstall
5. Verify installation
