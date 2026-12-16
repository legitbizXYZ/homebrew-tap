# homebrew-tap

[![legit{biz}](https://img.shields.io/badge/legit%7Bbiz%7D-%E2%80%94research-10b981?labelColor=050505)](https://research.legitbiz.xyz)
![license](https://img.shields.io/badge/license-MIT-050505)

official homebrew tap for [`legit{biz} —research`](https://research.legitbiz.xyz) tools.

## install

```bash
brew tap legitbizXYZ/tap
```

then install any tool:

```bash
brew install unredact-tools   # file metadata/redaction scanner & sanitizer (+ tesseract, ffmpeg)
brew install doxxx            # email & username OSINT CLI + MCP server
brew install govint           # 20-source US public-records OSINT CLI
brew install bettertui        # bettercap TUI & web dashboard (+ bettercap)
brew install amass-wizard     # OWASP Amass v5 API key & validation wizard (+ amass, yq, jq)
brew install lockbox          # age folder vaults, shredding, zero-knowledge share links
brew install cve-hunt         # vulnerability research workbench (hunt)
```

or install directly without tapping first:

```bash
brew install legitbizXYZ/tap/amass-wizard
```

## formulas

| formula | binary | system deps included | repo |
|---|---|---|---|
| `unredact-tools` | `unredact.tools`, `unredact` | `tesseract`, `ffmpeg`, `python@3.12` | [legitbizXYZ/unredact.tools](https://github.com/legitbizXYZ/unredact.tools) |
| `doxxx` | `doxxx`, `doxxx-mcp`, `doxxx-track` | `python@3.12` | [legitbizXYZ/doxxx](https://github.com/legitbizXYZ/doxxx) |
| `govint` | `govint` | `python@3.12` | [legitbizXYZ/govint](https://github.com/legitbizXYZ/govint) |
| `bettertui` | `bettertui`, `bettertui-web` | `bettercap`, `python@3.12` | [legitbizXYZ/bettertui](https://github.com/legitbizXYZ/bettertui) |
| `amass-wizard` | `amass-wizard` | `amass`, `yq`, `jq` | [legitbizXYZ/amass-wizard](https://github.com/legitbizXYZ/amass-wizard) |
| `lockbox` | `lockbox` | none (static binary) | [legitbizXYZ/lockbox](https://github.com/legitbizXYZ/lockbox) |
| `cve-hunt` | `hunt` | `python@3.13` | [legitbizXYZ/cve-hunt](https://github.com/legitbizXYZ/cve-hunt) |
