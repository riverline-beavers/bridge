# Security Policy

## Supported versions

The latest npm release of `@riverline/bridge-cli` is the supported version.

## Reporting a vulnerability

Please do not open a public issue for security-sensitive reports.

Use GitHub's private vulnerability reporting / security advisory flow for this repository when available. If that is unavailable, contact the maintainers privately and include:

- affected version
- impact
- reproduction steps
- suggested mitigation, if known

Bridge shells out to local tools and writes to tmux panes, so reports involving command injection, unsafe quoting, credential leakage, or unsafe filesystem writes are especially important.
