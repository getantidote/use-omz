0=${(%):-%N}
path=(${0:A:h}/mocks $path)

function plugin-load {
  fpath=($ZSH/plugins/$1 $fpath)
  source $ZSH/plugins/$1/$1.plugin.zsh
}

function subenv {
  if (( $# == 0 )); then
    subenv ZSH | subenv ZDOTDIR | subenv HOME
  else
    local sedexp="s|${(P)1}|\$$1|g"
    shift
    command sed "$sedexp" "$@"
  fi
}
