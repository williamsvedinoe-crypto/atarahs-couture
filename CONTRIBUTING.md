# Contributing to chula-dush

Thanks for your interest in improving chula-dush. This project is being shaped as an open-source, contributor-friendly ecosystem project, and we welcome help in documentation, testing, frontend polish, contract improvements, and product validation.

## Ways to contribute

- Report bugs and reproducible issues
- Suggest features or product improvements
- Improve documentation and onboarding
- Add tests and fix regressions
- Help refine the frontend experience or contract behavior

## Project layout

- [part-1-frontend](part-1-frontend) — React + TypeScript app
- [part-2-contracts](part-2-contracts) — Soroban smart contract code
- [part-3-bridge](part-3-bridge) — local bridge and demo utilities

## Quick start

### Frontend

```bash
cd part-1-frontend
npm install
npm run dev
```

### Contracts

```bash
cd part-2-contracts
cargo test
```

### Quality checks

```bash
cargo fmt --all -- --check
cargo clippy --all-targets --all-features -- -D warnings
```

## Before opening a PR

- Make sure your change is scoped and explained clearly
- Include tests when relevant
- Update docs if behavior changes
- Keep the PR focused on one improvement at a time

## Good first issues

Good starting points include:

- Improving setup instructions
- Fixing small UI issues
- Adding or improving tests
- Cleaning up docs and examples
- Making the app easier to run locally

## Code of conduct

Please read [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md) before contributing.
