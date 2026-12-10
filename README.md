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

## How it works

1. A project is tagged `vX.Y.Z` and a GitHub release is published.
2. The project's `notify-pkgs.yml` workflow dispatches a `release` event
   here with the package name and version (tag without the leading `v`).
3. `.github/workflows/build.yml` checks out this repo, sets `pkgver` in the
   matching PKGBUILD (`0.0.0` is only a placeholder), builds with `makepkg`
   in an `archlinux:base-devel` container, updates `axioncs.db` /
   `axioncs.files` with `repo-add`, and uploads everything to the `repo`
   release. Older versions of the same package are pruned.

`build.yml` can also be run manually (`workflow_dispatch`) with a package
name and version, which is how the initial packages were built.

## Adding a new package

1. Create a folder named after the project with a `PKGBUILD` in it:

   - `pkgver=0.0.0` placeholder — CI overwrites it and sets `pkgrel=1`.
   - `source` is the tag tarball: `$url/archive/refs/tags/v$pkgver.tar.gz`
     (the existing PKGBUILDs derive the tag from `pkgver`, turning `_`
     back into `-` so beta tags like `0.9.0_beta.13` work).
   - `sha256sums=('SKIP')`, and a real `build()`/`package()` with correct
     `depends`/`makedepends`.
2. Add `.github/workflows/notify-pkgs.yml` to the project repo, via branch
   + PR:

   ```yaml
   name: notify-pkgs

   on:
     release:
       types: [published]

   permissions:
     contents: read

   jobs:
     notify:
       runs-on: ubuntu-latest
       steps:
         - name: Dispatch to axioncs/pkgs
           env:
             GH_TOKEN: ${{ secrets.PKGS_TOKEN }}
             TAG: ${{ github.ref_name }}
           run: |
             set -eu
             gh api repos/axioncs/pkgs/dispatches \
               -f event_type=release \
               -f "client_payload[package]=<repo name>" \
               -f "client_payload[version]=${TAG#v}"
   ```
3. Create a fine-grained PAT with Contents read/write on `axioncs/pkgs`
   and store it in the project repo:

   ```sh
   gh secret set PKGS_TOKEN -R axioncs/<repo>
   ```
4. Trigger the first build manually from this repo's Actions tab
   (`build.yml`, package + version) to verify, before the next release.
