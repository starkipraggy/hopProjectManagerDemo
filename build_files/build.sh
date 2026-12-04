#!/bin/bash

set -ouex pipefail

# Copy the contents of system_files/ of the git repo to /
cp -avf "/ctx/system_files"/. /

### Install packages

# Packages can be installed from any enabled yum repo on the image.
# RPMfusion repos are available by default in ublue main images
# List of rpmfusion packages can be found here:
# https://mirrors.rpmfusion.org/mirrorlist?path=free/fedora/updates/43/x86_64/repoview/index.html&protocol=https&redirect=1

# Packages hop needs: terminal, editor, clipboard tools, and pipx to install hop
dnf5 install -y kitty neovim wl-clipboard git pipx

# Install hop system-wide so the hop and hopd commands are on every user's PATH
PIPX_HOME=/usr/lib/pipx PIPX_BIN_DIR=/usr/bin PIPX_MAN_DIR=/usr/share/man PIP_NO_CACHE_DIR=1 \
  pipx install git+https://github.com/artemave/hop

# Use a COPR Example:
#
# dnf5 -y copr enable ublue-os/staging
# dnf5 -y install package
# Disable COPRs so they don't end up enabled on the final image:
# dnf5 -y copr disable ublue-os/staging

#### Example for enabling a System Unit File

systemctl enable podman.socket
