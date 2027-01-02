# shellcheck shell=bash

#
# Environment variables
#
export BASH_SILENCE_DEPRECATION_WARNING=1 # macOS
export GOPATH="${HOME}/go"

# Takumi Guard
export PIP_INDEX_URL="https://pypi.flatt.tech/simple/"
export UV_INDEX_URL="https://pypi.flatt.tech/simple/"

#
# PATH and tools: later entries take precedence, so mise comes last
#
if [[ -f /opt/homebrew/bin/brew ]]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
fi

export PATH="${HOME}/.local/bin:${GOPATH}/bin:${PATH}"

if [[ -f "${HOME}/.local/bin/mise" ]]; then
  eval "$("${HOME}/.local/bin/mise" activate bash)"
fi

#
# Interactive use
#
if [[ -f /usr/share/bash-completion/bash_completion ]]; then
  # shellcheck source=/dev/null
  . /usr/share/bash-completion/bash_completion
elif [[ -f /opt/homebrew/etc/profile.d/bash_completion.sh ]]; then
  # shellcheck source=/dev/null
  . /opt/homebrew/etc/profile.d/bash_completion.sh
fi

# Share history between shells
PROMPT_COMMAND="history -a; history -c; history -r; ${PROMPT_COMMAND}"
shopt -u histappend

# Prompt: a blank line, user@host directory (branch *) (virtualenv), and $ on
# its own line
# The script ships with Git: Ubuntu, Homebrew, Xcode Command Line Tools
for git_prompt in \
  /usr/lib/git-core/git-sh-prompt \
  /opt/homebrew/etc/bash_completion.d/git-prompt.sh \
  /Library/Developer/CommandLineTools/usr/share/git-core/git-prompt.sh; do
  if [[ -f "${git_prompt}" ]]; then
    # shellcheck source=/dev/null
    . "${git_prompt}"
    break
  fi
done
unset git_prompt

# Show * for unstaged changes and + for staged ones
# shellcheck disable=SC2034
GIT_PS1_SHOWDIRTYSTATE=1
PS1='\n\[\e[38;2;200;100;188m\]\u'
PS1+='\[\e[38;2;245;220;230m\]@'
PS1+='\[\e[38;2;218;98;125m\]\h '
PS1+='\[\e[38;2;252;161;125m\]\W'
if declare -F __git_ps1 > /dev/null; then
  PS1+='\[\e[38;2;134;187;216m\]$(__git_ps1 " (%s)")'
fi
# Replaces the prefix that activate adds to PS1, which lands on the blank line
export VIRTUAL_ENV_DISABLE_PROMPT=1
PS1+='\[\e[38;2;134;187;216m\]${VIRTUAL_ENV:+ (${VIRTUAL_ENV##*/})}'
# Red after a failed command; __git_ps1 keeps $?
PS1+='\n\[\e[38;2;$( (($?)) && echo "255;85;85" || echo "245;220;230")m\]'
PS1+='\$ \[\e[0m\]'

# Fuzzy finder: Ctrl+R for history, Ctrl+T for files, Alt+C for directories,
# Ctrl+G for repositories
if [[ $- == *i* ]] && command -v fzf > /dev/null; then
  eval "$(fzf --bash)"

  ghq_cd() {
    local repo
    repo="$(ghq list | fzf)" || return
    cd "$(ghq root)/${repo}" || return
  }
  # Type the command instead of using bind -x, which leaves the prompt outdated
  bind '"\C-g": "\C-e \C-ughq_cd\C-m"'
fi

# ls on macOS needs CLICOLOR for --color=auto
alias ll='CLICOLOR=1 ls -lhF --color=auto'

# Ask before deleting or overwriting, except in the shells Claude Code runs,
# where the prompt goes unanswered and the command silently does nothing.
if [[ -z "${CLAUDECODE:-}" ]]; then
  alias cp='cp -i'
  alias mv='mv -i'
  alias rm='rm -i'
fi
