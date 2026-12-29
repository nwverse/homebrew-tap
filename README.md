# nwverse Homebrew tap

Homebrew formulae for [nwverse](https://github.com/nwverse) projects.

## Install Persona on macOS

Choose either package or install both. The desktop app connects to a hub.
The command-line tools can set up a new hub on an always-on Mac.

```sh
brew install --cask nwverse/tap/persona  # Persona.app, macOS 15 or later
brew install nwverse/tap/personad        # Apple Silicon or Intel CLI
personad version
```

For a **new** hub, start Docker Desktop or OrbStack for PostgreSQL, install
the agent you want to use, then run `personad hub setup`. Follow the
[setup guide](https://github.com/nwverse/persona/blob/main/docs/operations/getting-started.md)
to pair your devices. Neither package starts a service during installation.

- The app has its own updater. To request a Homebrew upgrade explicitly, run
  `brew upgrade --cask --greedy nwverse/tap/persona`.
- `brew upgrade nwverse/tap/personad` updates the CLI on your PATH. Use
  Persona's hub update controls for an existing installation. Its login
  services run a separate copy under `~/.persona/bin`.
- Remove a package with `brew uninstall --cask nwverse/tap/persona` or
  `brew uninstall nwverse/tap/personad`. Both leave the hub and its data intact.

## Install Disklessly

```sh
brew install --cask nwverse/tap/disklessly    # menu-bar app; also links disklessly and dkl
brew install nwverse/tap/disklessly-cli       # or only the CLI (macOS and Linux)
```

Install one or the other, not both.

`nwverse/tap` is this repository (`nwverse/homebrew-tap`); Homebrew shortens
`homebrew-` tap names, so `brew tap nwverse/tap` is the command to use.

The cask installs the signed, notarized **Disklessly.app** and links the CLI inside it.
The formula installs the `disklessly` command and the `dkl` alias; on macOS it also
installs `disklessly-stub`, the launcher that packed apps run through. Since 0.3.2 the
macOS binaries are signed with an Apple Developer ID and notarized, so no `xattr`
step is needed.

On Linux, Homebrew installs the matching build (x86_64 or aarch64). It needs
glibc 2.34 or newer, plus `libsqlite3`, `libcurl`, and `libxml2`. Offloading apps
is macOS only; the Linux build covers files and folders, container images, remote
machines, and coding-agent sessions. See
[docs/linux.md](https://github.com/nwverse/disklessly/blob/main/docs/linux.md).

## Verify a download

For Persona, the [stable releases](https://github.com/nwverse/persona/releases)
list SHA-256 digests for the universal DMG and the two compressed CLI archives.
The formula checks the downloaded `.gz` before extraction.

Disklessly release assets and their checksums are on the
[Disklessly releases](https://github.com/nwverse/disklessly/releases) page
(`SHA256SUMS`).
