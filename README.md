# homebrew-tap

The Homebrew tap of [lambdalisue](https://github.com/lambdalisue)'s projects.

| Project | Install |
| --- | --- |
| [Cattery](https://github.com/lambdalisue/cattery), a GUI terminal app built on the felis terminal daemon | `brew install --cask lambdalisue/tap/cattery` |
| [cclens](https://github.com/lambdalisue/cclens), a lens onto your Claude Code usage | `brew install lambdalisue/tap/cclens` |
| [OpenAssay](https://github.com/lambdalisue/openassay), how well a repository or package is kept up, in numbers with their evidence | `brew install lambdalisue/tap/openassay` |
| [Paneleter](https://github.com/lambdalisue/paneleter), a window manager that gives windows predictable places on each display | `brew install --cask lambdalisue/tap/paneleter` |
| [vitro](https://github.com/lambdalisue/vitro), disposable development VMs driven from a CLI | `brew install lambdalisue/tap/vitro` |

The apps are signed by a self-signed certificate, not by an Apple Developer
ID, so their casks remove the quarantine attribute after installing them.

## How it is updated

Each project's release updates its own entry, so do not edit versions and
checksums by hand:

- **Casks**: the release dispatches the cask's name, the version and the
  archive's checksum here, and `.github/workflows/update.yml` writes them into
  the cask.
- **Formulae**: the release renders the whole formula and pushes it here. Edit
  its template in the project's repository.
