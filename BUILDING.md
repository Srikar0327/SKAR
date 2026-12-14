# Building SKAR

SKAR is built the same way as Thunderbird, with SKAR's patches applied first.
These steps are for Windows; Linux and macOS work the same way with their own build tools.

## 1. Install the build tools

Follow Mozilla's guide for building Firefox on Windows (it installs MozillaBuild, Visual Studio
components and Rust): <https://firefox-source-docs.mozilla.org/setup/windows_build.html>

## 2. Get the source at the versions SKAR was made for

`patches/UPSTREAM.txt` lists two commit IDs. In a MozillaBuild shell:

```sh
git clone https://github.com/mozilla-firefox/firefox source
cd source
git checkout <firefox commit from UPSTREAM.txt>
git clone https://github.com/thunderbird/thunderbird-desktop comm
git -C comm checkout <thunderbird commit from UPSTREAM.txt>
```

## 3. Apply SKAR

```sh
git apply --whitespace=nowarn /path/to/SKAR/patches/firefox.patch
git -C comm apply --whitespace=nowarn /path/to/SKAR/patches/thunderbird.patch
cp /path/to/SKAR/build/mozconfig mozconfig
```

## 4. Build and package

```sh
./mach build
./mach package
./mach build installer
```

The installer is written to `obj-*/dist/install/sea/`.

## Updating the patches (for maintainers)

After changing SKAR in a working copy, refresh the patches from PowerShell:

```powershell
.\tools\export-patches.ps1 -Source "<path to your source folder>"
```
