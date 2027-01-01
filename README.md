# Clarity Browser for Linux

Unofficial RPM launcher that runs [Clarity Browser](https://github.com/CarlMaxwell/Clarity-Browser),
a privacy-focused Android browser, on Linux through Waydroid.

The APK is not included. On first run the launcher downloads it from the latest
upstream GitHub release, installs it into Waydroid and starts it.

## Status

| System | State |
| --- | --- |
| Fedora 45 KDE Plasma (Wayland), x86_64 | Runs (tested with the 0.1.0 package, before default window mode) |
| openSUSE | Not tested |
| aarch64 | Not tested |

## Requirements

- A Wayland session
- A kernel with Android binder support
- `waydroid`, `curl`, `python3`

## Install

```bash
# Fedora
sudo dnf install ./clarity-browser-linux-*.noarch.rpm

# openSUSE: add the Waydroid repository first (see below)
sudo zypper install --allow-unsigned-rpm ./clarity-browser-linux-*.noarch.rpm

sudo waydroid init      # first time only
clarity-browser
```

### openSUSE Tumbleweed: Waydroid repository

A plain Tumbleweed setup may not provide `waydroid`. Add the OBS repository
`Emulators:/Waydroid` before installing this package:

```bash
sudo zypper addrepo -f "https://download.opensuse.org/repositories/Emulators:/Waydroid/openSUSE_Tumbleweed/Emulators:Waydroid.repo"
sudo zypper refresh
sudo zypper install waydroid
```

zypper asks you to trust the repository key; check it before accepting.
This comes from a user report on the openSUSE forums (October 2026) and is not
tested by this project. Leap and Slowroll are not covered.

## Commands

| Command | Action |
| --- | --- |
| `clarity-browser` | Start Clarity, installing it first if needed |
| `clarity-browser install [FILE.apk]` | Install from a local APK, or from the latest release |
| `clarity-browser update` | Download and install the latest release |
| `clarity-browser remove` | Remove the app from Waydroid |
| `clarity-browser help` | Show usage |

## Troubleshooting

**`You must provide 'System OTA' and 'Vendor OTA' URLs`**

```bash
sudo systemctl stop waydroid-container
sudo waydroid init -f -c https://ota.waydro.id/system -v https://ota.waydro.id/vendor
sudo systemctl enable --now waydroid-container
```

**Window mode**

On first launch, the launcher turns on Waydroid's multi-window mode and restarts
the session once, so Clarity opens in its own window. This setting applies to all
Waydroid apps. To go back to full screen:

```bash
waydroid prop set persist.waydroid.multi_windows false
waydroid session stop
```

## Build the RPM

Run inside the source directory:

```bash
sudo dnf install rpm-build
rpmbuild -bb --define "_sourcedir $PWD" clarity-browser-linux.spec
```

The package is written to `~/rpmbuild/RPMS/noarch/`.

## Versioning

The package version matches the upstream version it was made for (1.1.2).
The launcher always fetches the latest release, so the installed app can be newer.

## Upstream tracking

Two GitHub Actions workflows keep the package current:

- `track-upstream.yml` checks daily for a newer Clarity Browser release.
- `update-spec.yml` runs when there is one. It updates the spec and this README,
  test-builds the RPM on Fedora, uploads it as a workflow artifact and commits
  the change. It can also be run by hand.

## Security

The download is checked against `SHA256SUMS.txt` when the release provides it.
The signing certificate is checked only if `apksigner` is installed.

## Authorship

Written by TwoTimeMilestone4, assisted by Claude.

## License

Apache-2.0. Clarity Browser belongs to its upstream author.
