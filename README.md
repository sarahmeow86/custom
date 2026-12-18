# sarahmeow86 Gentoo overlay

This overlay provides packages not available in the official Gentoo repository, mostly software from Linux Mint plus a few other tools.

## Packages

- **media-tv/hypnotix** - IPTV streaming application with support for live TV, movies and series
- **dev-python/cinemagoer** - Python bindings for the Internet Movie Database (IMDb)
- **x11-misc/circle-flags-svg** - Collection of circular SVG country and language flags
- **app-admin/topgrade** - Upgrades everything on the system with a single command
- **games-util/input-remapper** - Change and program the mapping of input device buttons (fixes a broken shebang present in GURU's ebuild)
- **app-misc/handy** - Offline speech-to-text dictation app using local whisper.cpp/ONNX models
- **gui-apps/kwtype** - Virtual keyboard input tool for KDE Plasma Wayland, used by app-misc/handy to type accented characters
- **dev-lang/bun-bin** - JavaScript runtime and package manager, needed to build app-misc/handy's frontend
- **sci-libs/onnxruntime** - ONNX Runtime machine learning inference library, used by app-misc/handy
- **dev-cpp/safeint** - C++ integer overflow protection library, needed to build sci-libs/onnxruntime
- **sci-libs/dlpack** - Common in-memory tensor structure, needed by sci-libs/onnxruntime with USE=python
  
## Installation

1. Add the overlay using eselect-repository:
```bash
sudo eselect repository add sarahmeow86 git https://github.com/sarahmeow86/custom.git
```

2. Sync the overlay:
```bash
sudo emaint sync -r sarahmeow86
```

3. Install packages:
```bash
sudo emerge --ask media-tv/hypnotix
```

## Automatic updates

The `Autobump` workflow (`.github/workflows/autobump.yml`) runs every day and follows each package's upstream, as listed in `.github/autobump/packages.json` (GitHub releases, tags or commits, the Linux Mint pool). For every package behind upstream it renames the newest ebuild to the new version, regenerates CRATES for Rust packages with pycargoebuild, updates Manifest and md5-cache, and requires pkgcheck to report nothing new compared with the previous version. Packages marked `"prepare": true` (app-misc/handy) must also get through `ebuild … prepare` and `cargo metadata --offline` (so a crate missing from CRATES is caught), and its src_prepare derives every git-crate fix-up from GIT_CRATES and dies on anything it does not recognise. Each bump is pushed to master as its own commit; packages marked `"review": true` get a pull request instead, and a failed bump opens an issue. Run it locally with `.github/autobump/autobump.py --check` (report only) or without `--check` to commit the bumps. To add a package, give it an entry in `packages.json`.

## Notes

- All packages are marked as stable; most target `amd64 x86`, while app-admin/topgrade, games-util/input-remapper, app-misc/handy and its dependencies are `amd64`-only (dev-lang/bun-bin also `arm64`)
- Source packages are fetched from packages.linuxmint.com, crates.io and GitHub
- app-misc/handy's src_compile reaches the network (RESTRICT="network-sandbox") to run `bun install`/`bun run build` for its JS frontend, since there's no Gentoo vendoring tool for the Bun/npm ecosystem equivalent to pycargoebuild for Rust
- The overlay uses EAPI=8

## Brave Origin

www-client/brave-origin (with its -beta and -nightly channels) used to live here and has moved to
[another-brave-overlay](https://github.com/falbrechtskirchinger/another-brave-overlay) by falbrechtskirchinger,
which the ebuilds here were based on: install it from there.

## Credits

dev-lang/bun-bin, sci-libs/onnxruntime, dev-cpp/safeint and sci-libs/dlpack come from
[GURU](https://wiki.gentoo.org/wiki/Project:GURU), so that app-misc/handy installs from this overlay and
::gentoo alone.

## License

Ebuilds and eclasses are distributed under the GNU General Public License v2, see `LICENSE`.
