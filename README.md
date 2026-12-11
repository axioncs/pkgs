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

Add this to `/etc/pacman.conf`:

```ini
[axioncs]
SigLevel = Optional TrustAll
Server = https://github.com/axioncs/pkgs/releases/download/repo
```

Then:

```sh
sudo pacman -Syu
sudo pacman -S <name>
```
