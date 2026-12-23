# hello-go

TODO: one paragraph on what this is and who uses it.

- Kind: command-line tool in Go
- Runs on: the Mac (macOS arm64). See `/opt/carthage/TARGET.md`.
- Proof needed before calling work done: `just check` here, then a green macOS job

The environment-wide rules in `/opt/carthage/AGENTS.md` apply. This file adds the
project specifics.

## Commands

| Command | What it does |
|---|---|
| `just setup` | install pinned tools and dependencies |
| `just test` | run the tests |
| `just check` | lint, tests, macOS cross-check, portability check; must pass before every push |
| `just build` | build for the machine you are on |
| `just install` | install for the current user |
| `just cross` | compile and vet for darwin/arm64 |
| `just build-mac` | cross-compile a Mac binary into `dist/` |

## Layout

- `main.go`, `main_test.go`: the program and its tests. Split into packages under `internal/` as it grows.

## Getting it onto the Mac

On the Mac: `git pull && mise install && just install`. The binary lands in
`~/.local/bin/hello-go`. The macOS CI job also uploads a native binary as an artifact
(`gh run download`).

## Notes for agents

- Keep cgo off (`CGO_ENABLED=0`). With cgo, cross-compiling from here stops working.
- Prefer the standard library. Each dependency is something the human has to trust on
  their own laptop.
- Code that differs per OS goes in `_darwin.go` / `_linux.go` files, each with a test.
