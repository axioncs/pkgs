# pkgs

Central Arch Linux package repository for axioncs projects. PKGBUILDs live
here (and only here — no AUR), GitHub Actions builds them from release tags,
and the built packages plus the pacman databases are served from the assets
of the [`repo`](https://github.com/axioncs/pkgs/releases/tag/repo) release.

Available packages:

| Package | Project |
| --- | --- |
| `ember` | [axioncs/ember](https://github.com/axioncs/ember) — Steam library tooling |
| `chaostracer` | [axioncs/chaostracer](https://github.com/axioncs/chaostracer) — desktop productivity meter |

## Setup

Packages and databases are signed. Import the key and check that the
fingerprint matches `7E052005838B70A093E4C276BB2C78B9FD4D50D8` before trusting it:

```sh
curl -fsSLO https://raw.githubusercontent.com/axioncs/pkgs/HEAD/axioncs.gpg
gpg --show-keys --with-fingerprint axioncs.gpg
sudo pacman-key --add axioncs.gpg
sudo pacman-key --lsign-key 7E052005838B70A093E4C276BB2C78B9FD4D50D8
```

Add this to `/etc/pacman.conf`:

```ini
[axioncs]
SigLevel = Required
Server = https://github.com/axioncs/pkgs/releases/download/repo
```

Then:

```sh
sudo pacman -Syu
sudo pacman -S <name>
```

## Maintaining

The build workflow needs a `GPG_PRIVATE_KEY` secret: an ASCII-armored key
without a passphrase, used only for this repository. The matching public key
is committed here as `axioncs.gpg`.

To ship a packaging-only fix, run the **build** workflow again with the same
version. `pkgrel` increases automatically.
