load test_helper

@test "1password plugin fails without use-omz" {
  zsh_run 'source $ZSH/plugins/1password/1password.plugin.zsh'
  [ -n "$output" ]
}

@test "1password plugin loads with use-omz" {
  zsh_run 'source use-omz.zsh && plugin-load 1password'
  [ -z "$output" ]
}
