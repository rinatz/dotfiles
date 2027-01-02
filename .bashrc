# shellcheck shell=bash

if [[ -f /etc/profile ]]; then
  # shellcheck source=/dev/null
  . /etc/profile
fi

if [[ -f /etc/bashrc ]]; then
  # shellcheck source=/dev/null
  . /etc/bashrc
fi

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

alias ll='ls -lhF'

# Ask before deleting or overwriting, except in the shells Claude Code runs,
# where the prompt goes unanswered and the command silently does nothing.
if [[ -z "${CLAUDECODE:-}" ]]; then
  alias cp='cp -i'
  alias mv='mv -i'
  alias rm='rm -i'
fi
