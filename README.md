# hopProjectManagerDemo

An immutable Fedora desktop image for trying out [hop](https://github.com/artemave/hop), a project session manager built on Sway and Kitty.

The image is built from the Universal Blue [image-template](https://github.com/ublue-os/image-template). GitHub Actions rebuilds it on every push to `main` and once a day, then signs it with cosign and publishes it to GitHub Container Registry.

## What's in the image

- **Base:** Fedora Sway Atomic 45 (`quay.io/fedora-ostree-desktops/sway-atomic:45`)
- **Terminal:** Kitty
- **Editor:** Neovim
- **Clipboard:** wl-clipboard, for image paste in hop
- **hop:** installed system-wide, so `hop` and `hopd` are on every user's PATH
- **hopd:** started automatically with Sway, from `/etc/sway/config.d/hop.conf`

## Switch to this image

On a machine that already runs a bootc or Fedora Atomic image:

```bash
sudo bootc switch ghcr.io/starkipraggy/hopprojectmanagerdemo
```

If your system doesn't have bootc yet, use rpm-ostree instead:

```bash
sudo rpm-ostree rebase ostree-unverified-registry:ghcr.io/starkipraggy/hopprojectmanagerdemo:latest
```

Reboot, then choose the Sway session at login.

## Use hop

After logging in to Sway, `hopd` is already running. See the [hop README](https://github.com/artemave/hop) for commands and project configuration.

## Verify the image signature

Images are signed with the key in [`cosign.pub`](./cosign.pub):

```bash
cosign verify --key cosign.pub ghcr.io/starkipraggy/hopprojectmanagerdemo
```

## Customize

- **Base image:** edit the `FROM` line in [`Containerfile`](./Containerfile).
- **Packages and setup:** edit [`build_files/build.sh`](./build_files/build.sh).
- **Files copied into the image:** add them under [`system_files/`](./system_files), which is copied to `/`.
- **Image name:** edit [`image-template.env`](./image-template.env).

Pushing to `main` starts a new build. Changes that only touch README files don't.

## Build locally

With `just` and `podman` installed:

```bash
just build
```

See the [`Justfile`](./Justfile) for VM and ISO recipes.
