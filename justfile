# Run `just` to list recipes. The same recipes work on Carthage, on CI and on the Mac.
set shell := ["bash", "-euo", "pipefail", "-c"]

name := "hello-go"

# list recipes
default:
    @just --list

# install pinned tools and dependencies; the first thing to run on any machine
setup:
    mise install
    go mod download

test:
    go test ./...

lint:
    go vet ./...
    @unformatted="$(gofmt -l .)"; if [ -n "$unformatted" ]; then echo "needs gofmt:"; echo "$unformatted"; exit 1; fi

# compile and vet for the Mac (darwin/arm64) without running anything
cross:
    GOOS=darwin GOARCH=arm64 CGO_ENABLED=0 go build -o /dev/null ./...
    GOOS=darwin GOARCH=arm64 CGO_ENABLED=0 go vet ./...

portability:
    bash scripts/portability-check.sh

# everything that must pass before a push
check: lint test cross portability

build:
    go build -o bin/{{name}} .

# cross-compiled Mac binary, written to dist/
build-mac:
    GOOS=darwin GOARCH=arm64 CGO_ENABLED=0 go build -o dist/{{name}}-darwin-arm64 .

# install into ~/.local/bin on the machine you run this on
install: build
    mkdir -p "$HOME/.local/bin"
    install -m 755 bin/{{name}} "$HOME/.local/bin/{{name}}"
