# Contributing

Thanks for helping improve Bridge.

## Local development

Prerequisites:

- Node.js 18+
- npm
- bash
- tmux

Install dependencies and run checks:

```bash
npm install
npm test
npm run pack:check
```

The CLI entrypoint is the `bridge` bash script. The setup installer is `setup.sh`.

## Commit style

Bridge uses semantic-release, so commit messages control version bumps:

- `fix: ...` creates a patch release
- `feat: ...` creates a minor release
- `feat!: ...` or `BREAKING CHANGE:` creates a major release
- `docs:`, `test:`, `chore:` normally do not publish a new npm version

## Pull requests

Before opening a PR:

1. Run `npm test`.
2. Run `npm run pack:check` if package contents changed.
3. Avoid committing local paths, machine-specific config, transcripts, session logs, tokens, or credentials.
4. Keep changes small and focused.

## Design principles

Bridge should stay boring:

- no daemon by default
- no SDK requirement
- no hidden home-directory mutation during npm install
- explicit `bridge setup` for installing global config and skills
- tmux remains the core transport
