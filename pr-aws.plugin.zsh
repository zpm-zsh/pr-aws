#!/usr/bin/env zsh

0="${${ZERO:-${0:#$ZSH_ARGZERO}}:-${(%):-%N}}"
0="${${(M)0:#/*}:-$PWD/$0}"

: ${PR_AWS_SYMBOL:='󰸏'}
: ${PR_AWS_SHOW_REGION:=0}

if (( $+functions[zpm] )); then
  zpm load zpm-zsh/colors
fi

typeset -g pr_aws=''

function _pr_aws() {
  local profile="${AWS_PROFILE:-$AWS_VAULT}"

  if [[ -z $profile ]]; then
    pr_aws=''
    return
  fi

  local text="${profile//\%/%%}"
  if [[ $PR_AWS_SHOW_REGION == 1 ]]; then
    local region="${AWS_REGION:-$AWS_DEFAULT_REGION}"
    [[ -n $region ]] && text+=" (${region//\%/%%})"
  fi

  pr_aws=" %{${c[yellow]}${c[bold]}%}${PR_AWS_SYMBOL//\%/%%} ${text}%{${c[reset]}%}"
}

autoload -Uz add-zsh-hook
add-zsh-hook precmd _pr_aws
_pr_aws
