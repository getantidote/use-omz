PRJ_ROOT=$(cd "$BATS_TEST_DIRNAME/.." && pwd)
ZSH=$PRJ_ROOT/.oh-my-zsh

# Plugins that call brew would re-download its API data into the temp HOME.
BREW_CACHE=$(command -v brew >/dev/null && brew --cache)

# Run zsh code in a clean env from the project root, with tests/__init__.zsh loaded.
zsh_run() {
  run env -i PATH="$PATH" HOME="$BATS_TEST_TMPDIR" PAGER=cat ZSH="$ZSH" PRJ_ROOT="$PRJ_ROOT" \
    ${BREW_CACHE:+HOMEBREW_CACHE="$BREW_CACHE"} \
    zsh -f -c "cd \$PRJ_ROOT && source tests/__init__.zsh && $1"
}
