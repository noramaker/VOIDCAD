<p align="center"><img src="assets/voidcad/logo-light.png" width="480" alt="VOIDCAD"></p>

**English** · [日本語](README_ja.md)

# VOIDCAD

**[v0.1.0-alpha](VOIDCAD_VERSION) · Windows x64 · Pre-release**

VOIDCAD is an open-source desktop CAD application for drawing, annotating and printing plans. It builds on CADCraft and adds a Japanese interface, localized command prompts and Japanese font handling.

Our goal is to make CAD free for everyone to use and easy for individuals and companies to adapt to their own design work. You can start with a drawing, change a tool to suit your workflow and share the improvement with others.

**VOIDCAD Project Founder & Maintainer** — Kazuhiko Ohira ([@noramaker](https://github.com/noramaker))

## What you can do today

| Task | Implemented features |
| --- | --- |
| Draw and edit | Lines, polylines, arcs, circles, hatches and blocks. Move, copy, offset, trim and extend objects. |
| Draft precisely | Object snaps, orthographic mode, polar tracking, coordinate entry and geometric constraints |
| Organize and annotate | Layers, object properties, dimensions, text, multileaders and tables |
| Work in Japanese | Menus, dialogs, properties and dynamic prompts. Command names such as `LINE` remain unchanged. [Localization notes](docs/localization-ja.md) |
| Exchange drawings | Read and write DXF and DWG within the [documented format limits](docs/file-format-parity.md) |
| Prepare sheets | Layouts, viewports, page setups, PDF plotting and SVG/PNG export |

**Work on copies during the alpha.** Saving can discard unsupported entities. Keep the original, use `SAVEAS` with a new name and reopen the result in the receiving application to check geometry, text and dimensions. VOIDCAD does not guarantee full compatibility with other CAD software.

## Platforms and verification

| Platform | VOIDCAD status |
| --- | --- |
| Windows x64 (MSVC) | Release build, launch and Japanese UI checked locally. Windows uses DirectX 12 by default. |
| Windows ARM64, macOS, Linux, FreeBSD | No verified VOIDCAD build and launch on these platforms |
| WebAssembly | Upstream web code is present. Browser operation is unverified. |

### Windows x64 testing for v0.1.0-alpha

- We have not tested VOIDCAD on a separate PC without development tools installed.
- Before the privacy changes, all 1,810 automated tests passed.
- After removing local build paths from the executable, we verified startup, basic drawing, and saving and reopening both DWG and DXF files. We did not rerun the full automated test suite on this build.
- This is an alpha release. We cannot guarantee stability in production use or full compatibility with other CAD software.

The table of features describes implemented code. End-to-end checks of every command, printer and drawing format are still pending. Upstream reports DWG R13/R14 reading as untested and DWG 2018 reading as tested only with synthetic files. Japanese text display also depends on available system fonts.

## Download and run

**Windows security notice:** The v0.1.0-alpha executable is unsigned. Windows may display a SmartScreen or unknown publisher warning. Check the source and the published SHA-256, when available, before running it.

There is no public VOIDCAD download, installer or ZIP yet. If you already have the VOIDCAD source tree, follow the steps below. CADCraft release packages install the upstream application.

### Build from source on Windows x64

1. Install Git, Rust 1.95 or newer with Cargo (stable MSVC toolchain via rustup), and Visual Studio Build Tools with **Desktop development with C++** and a Windows SDK.
2. Open PowerShell in the VOIDCAD source directory containing `Cargo.toml` and `VOIDCAD_VERSION`. The first build needs network access to fetch dependencies.
3. Build the desktop app and open the sample drawing.

For public builds use the [Windows release script](packaging/windows/build-voidcad.ps1). It remaps local paths, checks the executable and prints its SHA-256. Stop if the check fails. If dependencies are cached, you can append `-Offline` to the script invocation.

```powershell
powershell.exe -NoProfile -File .\packaging\windows\build-voidcad.ps1
if ($LASTEXITCODE -ne 0) { throw 'Release build or privacy check failed' }
.\target\release\voidcad.exe --sample
```

The Cargo package keeps its upstream name `cadcraft`. To start normally, open `target\release\voidcad.exe` directly. No separate installer is needed for this build. Windows stores settings under `%APPDATA%\VOIDCAD` and autosaves in its `autosave` folder. If you override `VOIDCAD_CONFIG_DIR`, keep it separate from CADCraft.

Try `CIRCLE` in the command line, pick a center and enter a radius. Use `ZOOM` to inspect the result.

<a id="drive-it-from-agents-mcp-and-the-cli"></a>

### Optional command-line tools

The inherited [CLI](docs/cli.md) and [MCP server](docs/mcp.md) are separate from the desktop executable. To inspect CLI options from source, run `cargo run --locked -p cadcraft-cli -- --help`. These workflows have not been verified for this alpha.

## Plans and participation

Priorities for future work include testing real-world drawing exchange, refining Japanese terminology and preparing a Windows distribution. These are goals, with no scheduled release date.

Once the VOIDCAD repository is public, use **GitHub Issues** for bug reports and feature requests and **Pull Requests** for code, documentation and translation improvements. Include your version, OS, reproduction steps and expected result. Remove confidential information from sample drawings. See [Contributing](CONTRIBUTING.md) for the review process.

## License and credits

> Modified by the VOIDCAD project from CADCraft v0.22.0 (8273ef22).

VOIDCAD is an independent fork of [CADCraft v0.22.0](https://github.com/storytold/cadcraft/tree/8273ef22), based on the Japanese revision `b7417e1e`. CADCraft was created by the [ArtCraft](https://getartcraft.com/) team and [CADCraft contributors](docs/contributors.md). VOIDCAD is independently maintained.

Copyright (c) 2026 ArtCraft Team and the CADCraft contributors.

The project code is available under [MIT](LICENSE-MIT) OR [Apache-2.0](LICENSE-APACHE), at your option. Personal and commercial use, modification and redistribution are permitted under the chosen terms. Third-party components and assets retain their own terms.

CADCraft’s icons, single-stroke drafting font, hatch patterns, linetypes and sample drawings are original, code-generated work. The ArtCraft name, wordmark and logos are trademarks of the ArtCraft Team, excluded from the code license. The [ArtCraft terms](docs/brand/LICENSE-brand.txt) restrict use to unmodified marks in the repository and CADCraft and require their removal from distributed forks and modified versions. See the separate [VOIDCAD brand policy](BRAND-GUIDELINES.md).

- [NOTICE](NOTICE) · [Asset, translation and AI credits](ATTRIBUTION.md)
- [Third-party notices](THIRD-PARTY-NOTICES.txt) · [Embedded fonts](licenses/fonts/README.md) · [MPL source access](SOURCE-CODE.md)
- [Distribution checklist](docs/voidcad-distribution.md)
