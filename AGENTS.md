# use-omz

A Zsh plugin that lets antidote load Oh My Zsh (OMZ) plugins as if OMZ were installed the usual way.

## Rules

- No AI attribution in commits or PRs: no `Co-authored-by` trailers for AI tools, no "Generated with" lines, no robot emoji. CI rejects PRs that have them.
- Mirror OMZ's behavior, even the parts that aren't ideal. Its implementation doesn't need to match.
- Keep it working on older Zsh releases, not just the latest. Features like `[[ -v ]]` have broken older versions before.
- Follow the existing patterns in `use-omz.zsh`: one lazy stub per OMZ lib, guarded with `${+functions[name]}` so user-defined functions win.
- Expect OMZ to keep changing. Prefer code that picks up new upstream files on its own over hardcoded lists (eg: autoload everything in `$ZSH/functions` rather than naming each function).
- Every behavior change comes with a test.

## Tests

Tests are [bats](https://github.com/bats-core/bats-core) files in `tests/`. Each test runs zsh code through `zsh_run` from `tests/test_helper.bash`, in a clean env with a temp `HOME`. They run against an OMZ clone in `.oh-my-zsh/` (gitignored), which `runtests` clones if missing.

```zsh
./tests/bin/runtests                  # everything
./tests/bin/runtests tests/cli.bats   # one file
```

`tests/plugins.bats` registers one test per OMZ plugin that calls `compdef`.

Write the failing test first when fixing a bug.

## Commits

Conventional Commits: `fix(scope): short imperative headline`, headline 50 characters or less, body as short bullets.
