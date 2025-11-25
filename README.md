# APT Repository for Moth

This repository hosts the Debian/Ubuntu APT packages for [Moth](https://github.com/tsmarsh/moth), a simple file-based issue tracker.

## Installation

### Ubuntu / Debian

```bash
# Add the repository GPG key
curl -fsSL https://tsmarsh.github.io/apt-moth/KEY.gpg | sudo gpg --dearmor -o /usr/share/keyrings/moth-archive-keyring.gpg

# Add the repository
echo "deb [signed-by=/usr/share/keyrings/moth-archive-keyring.gpg] https://tsmarsh.github.io/apt-moth stable main" | sudo tee /etc/apt/sources.list.d/moth.list

# Update and install
sudo apt update
sudo apt install moth
```

## Supported Distributions

- Ubuntu 20.04+ (Focal and newer)
- Debian 11+ (Bullseye and newer)

## Supported Architectures

- amd64 (x86_64)
- arm64 (aarch64)

## Upgrade

```bash
sudo apt update
sudo apt upgrade moth
```

## Uninstall

```bash
sudo apt remove moth
```

## About Moth

Moth is a git-style, file-based issue tracker that stores issues as markdown files. Perfect for teams who want their issue tracking in version control alongside their code.

Learn more at [https://github.com/tsmarsh/moth](https://github.com/tsmarsh/moth)
