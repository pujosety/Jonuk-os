# Joining jonuk-os build orchestration to joel-open CLI

## Why this file exists
`joel-open` is the local AI software-engineering framework that already lives at `C:\Users\Pujo\joel-open`. Rather than starting another tooling stack, treat `joel-open` as the orchestrator for Jonuk OS packaging, QA, and release.

## Integration path
- Add Jonuk OS subcommands under `joel-open`:
  - `joel-open jonuk iso build`
  - `joel-open jonuk qa vm`
  - `joel-open jonuk release publish`
- Shared artifacts under:
  - `joel-open/templates/jonuk`
  - `joel-open/lib/jonuk.js`
