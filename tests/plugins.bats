load test_helper

# Deprecated plugins warn on load, same as under OMZ.
plugin_loads() {
  zsh_run "source use-omz.zsh && source \$ZSH/lib/*.zsh && plugin-load $1 2>&1 | subenv ZSH | grep -v 'oh-my-zsh\] The .* plugin is deprecated'"
  [ -z "$output" ]
}

# One test per OMZ plugin that calls compdef.
for dir in "$ZSH"/plugins/*/; do
  name=$(basename "$dir")
  file=$dir$name.plugin.zsh
  [[ -r $file ]] && grep -q compdef "$file" || continue
  bats_test_function --description "plugin $name loads" -- plugin_loads "$name"
done
