# AGENTS.md

Conventions for humans and coding agents working in this repository.

Read [README.md](README.md) before making changes—specifically **Research process**, **Project layout**, and **Git conventions**. Follow those conventions and never invent issue codes.

## Common commands

Run `nix develop` first to use the Go and Typst versions pinned by `flake.lock`.
Alternatively, prefix a command with `nix develop --command`.
Environment and editor setup are documented in `docs/src/sections/development.typ`.

```sh
go test ./...      # run Go tests (baseline suites must pass)
sh docs/build.sh   # compile docs/src/main.typ into docs/build/research.pdf
```

## Git and PR workflow

- `main` is updated through pull requests on GitHub; do not push directly to `main`.
- Before creating a branch, committing, opening a PR, or merging, verify the branch name, commit summary, PR title, and merge method against `README.md`'s **Git conventions** section.
- Commit format: `<type>(<optional-scope>): <lower-case imperative summary>` (no trailing period, ≤ 72 chars), using the repo types (`subject`, `test`, `fault`, `run`, `docs`, `fix`, `refactor`, `ci`, `chore`).
- Separate `test(...)` authoring commits from `fault(...)` and `run(...)` evaluation commits.
- Before merging, rebase onto the latest `main` (`--force-with-lease` if already pushed), rerun `go test ./...` and `sh docs/build.sh`, and merge with a **merge commit** (not squash or rebase-merge).

## Research records and generated files

- Typst sources are canonical. Keep experiment reports as structured data in `record.typ` beside the test code, following `docs/templates/experiment.typ`, and register each record in `docs/src/experiments.typ`.
- Do not commit generated outputs (`/docs/build/`, `*.test`, `coverage.out`). Keep plain-text run commands, seeds, and logs in `runs/`.
- Do not keep long-lived fault branches; store faults under `experiments/<comparison>/faults/`.
- Preserve unrelated work and report which checks actually ran.
