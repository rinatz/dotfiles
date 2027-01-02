# shellcheck shell=bash

#
# Environment variables
#
export BASH_SILENCE_DEPRECATION_WARNING=1 # macOS
export CLICOLOR=1 # Color ls on macOS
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

if [[ -f "${HOME}/.cargo/env" ]]; then
  # shellcheck source=/dev/null
  . "${HOME}/.cargo/env"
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

# Prompt: user@host:directory (branch *)[exit code] $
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
PS1='\[\e[38;2;166;227;161m\]\u\[\e[0m\]@'
PS1+='\[\e[38;2;137;180;250m\]\h\[\e[0m\]:'
PS1+='\[\e[38;2;249;226;175m\]\W\[\e[0m\]'
if declare -F __git_ps1 > /dev/null; then
  PS1+='\[\e[38;2;245;194;231m\]$(__git_ps1 " (%s)")\[\e[0m\]'
fi
# __git_ps1 keeps $?, so this still shows the status of the last command.
PS1+='\[\e[38;2;248;184;135m\][\[\e[0m\]'
PS1+='\[\e[38;2;243;139;168m\]$?\[\e[0m\]'
PS1+='\[\e[38;2;248;184;135m\]]\[\e[0m\]'
PS1+='\[\e[38;2;205;214;244m\] \$ \[\e[0m\]'

alias ll='ls -lhF'

# Not in the shells Claude Code runs, where the trailing slashes end up in file
# names, and the prompts to confirm go unanswered so the commands do nothing.
if [[ -z "${CLAUDECODE:-}" ]]; then
  if [[ "${OSTYPE}" == linux* ]]; then
    alias ls='ls -p --color=auto --group-directories-first'
  else
    alias ls='ls -p' # ls on macOS cannot list directories first
  fi
  alias cp='cp -i'
  alias mv='mv -i'
  alias rm='rm -i'
fi
