# ProposalMaker_

Big Binary Tech proposal workspace for building, revising, and printing branded HTML proposals.

## First Command After Cloning

Run this from the repository root:

```powershell
PowerShell -ExecutionPolicy Bypass -File .\00_SETUP_FIRST.ps1
```

Git and GitHub do not auto-run repository scripts on clone for security. The setup file is named `00_SETUP_FIRST.ps1` so it appears first and is the intended first command after cloning.

## What The Setup Checks

- Required proposal, template, logo, and agent files are present.
- `exports/` and `work/` folders exist for local generated files.
- Git branch, remote, and working tree state are visible.
- Chrome is available for headless PDF export.
- Optional graphify tooling is available when installed.

## Main Files

- `proposal_template.html`: Canonical BBT proposal template and reusable component styles.
- `BBT_Proposal_ITB_TMS_202605.html`: Current complete ITB proposal.
- `BBT_Proposal_ITB_TMS_202605_P1.html`: Phase I proposal split.
- `BBT_Proposal_ITB_TMS_202605_P2.html`: Phase II proposal split.
- `bbt_logo_transparent.png`: Shared BBT logo asset.
- `bbt-business-developer.md`: Business proposal generation rules.
- `bbt-proposal-designer.md`: HTML proposal design rules.
- `CLAUDE.md`: Workspace operating rules for coding agents.

## Editing Workflow

1. Run `00_SETUP_FIRST.ps1` after cloning.
2. Edit proposal content in the relevant HTML file.
3. Keep reusable styles/components in `proposal_template.html`.
4. Update the markdown agent files when proposal structure or design rules change.
5. Render/print from Chrome using A4 portrait, margins default, background graphics enabled.
6. Commit and push changes to keep the clone reproducible.

## PDF Export Example

```powershell
$chrome = "C:\Program Files\Google\Chrome\Application\chrome.exe"
& $chrome --headless=new --disable-gpu --no-pdf-header-footer --print-to-pdf="$PWD\exports\proposal.pdf" "$PWD\BBT_Proposal_ITB_TMS_202605.html"
```

## Repository Hygiene

Generated exports, temporary work files, dependency folders, and logs are ignored by default. Source proposal HTML, templates, markdown rules, logo assets, and source PDFs should be committed.
