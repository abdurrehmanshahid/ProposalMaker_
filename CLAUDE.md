## Active Proposal Workspace

This folder is intentionally kept small to reduce assistant context usage.

## Clone Setup

After cloning this repository, run the first setup file from the repository root:

```powershell
PowerShell -ExecutionPolicy Bypass -File .\00_SETUP_FIRST.ps1
```

Git does not auto-run repository scripts on clone. The setup file is intentionally named first so new users can identify the required bootstrap step immediately.

Keep in the active folder:
- `00_SETUP_FIRST.ps1`
- `README.md`
- `bbt-business-developer.md`
- `bbt-proposal-designer.md`
- `bbt_logo_transparent.png`
- `proposal_template.html`
- `CLAUDE.md`
- `.claude/`

## Final Proposal Cleanup

After a proposal is final for the time being, automatically purge the workspace:

1. Create an archive folder beside this project:
   `..\Completed_Proposals_Archive\BBT_Proposal_Cowork_archive_YYYYMMDD_HHMMSS`
2. Move all completed proposal outputs, generated files, exports, dependency folders, temp folders, and helper scripts into that archive.
3. Leave only the active workspace files listed above.
4. If `.git` exists and the purge would create a large deletion status, move `.git` into the same archive as well so the active folder remains lightweight.
5. Do not delete archived files. Move them only.

Typical files to archive after finalization include proposal HTML/PDF/PPTX exports, `node_modules`, `graphify-out`, `package*.json`, generated logs, zips, and one-off extraction or deck scripts.

Do not archive or remove `00_SETUP_FIRST.ps1`, `README.md`, `.gitignore`, or `.gitattributes`; these files keep fresh clones reproducible.
