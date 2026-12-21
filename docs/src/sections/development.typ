= Development environment <development>

The repository's `flake.nix` provides Go, gopls, Delve, Go tools, and Typst.
`flake.lock` pins the package collection used to obtain them. This does not
change global mise or system toolchains.

Enter the environment from the repository root:

```sh
nix develop
go version
go test ./...
sh docs/build.sh
```

For a single command, use `nix develop --command go test ./...` or
`nix develop --command sh docs/build.sh`.

For VSCodium, close existing editor processes and launch `codium .` from inside
`nix develop` so the Go extension inherits the environment. An already-running
editor may keep its old PATH.

Go's automatic toolchain download is disabled in this shell so the pinned Nix
compiler is used. If the module requires a newer compiler, update the flake input
deliberately with `nix flake update nixpkgs`, rerun validation, and include the
lock-file change in the pull request.
