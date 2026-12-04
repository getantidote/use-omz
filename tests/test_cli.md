# OMZ lib: cli

## Setup

```zsh
% source ./tests/__init__.zsh
% t_setup
%
```

## omz

```zsh
% source use-omz.zsh
% omz version 2>&1 >/dev/null; echo $?
0
% print -l $^fpath/_omz(N) | subenv ZSH
$ZSH/completions/_omz
% for fn in $ZSH/functions/*(N.:t); do (( $+functions[$fn] )) || echo "missing $fn"; done
%
```

## Teardown

```zsh
% source ./tests/__init__.zsh
% t_teardown
%
```
