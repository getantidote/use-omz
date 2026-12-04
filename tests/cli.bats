load test_helper

@test "omz runs without recursing" {
  zsh_run 'source use-omz.zsh && omz version >/dev/null'
  [ "$status" -eq 0 ]
  [ -z "$output" ]
}

@test "omz completion is on fpath" {
  zsh_run 'source use-omz.zsh && print -l $^fpath/_omz(N)'
  [ "$output" = "$ZSH/completions/_omz" ]
}

@test "every file in \$ZSH/functions is autoloaded" {
  zsh_run 'source use-omz.zsh && for fn in $ZSH/functions/*(N.:t); do (( $+functions[$fn] )) || echo "missing $fn"; done'
  [ -z "$output" ]
}
