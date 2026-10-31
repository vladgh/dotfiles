#!/usr/bin/env zsh

# Minimal ZSH configuration
setopt autocd              # cd by typing directory name
setopt interactive_comments # Allow comments in interactive shell

# case-insensitive globbing
setopt NO_CASE_GLOB

# history
HISTFILE=${ZDOTDIR:-$HOME}/.zsh_history
HISTSIZE=100000
SAVEHIST=50000
setopt EXTENDED_HISTORY         # record timestamp of command in HISTFILE
setopt SHARE_HISTORY            # share history across multiple zsh sessions
setopt HIST_EXPIRE_DUPS_FIRST   # expire duplicates first
setopt HIST_IGNORE_DUPS         # do not store duplications
setopt HIST_IGNORE_SPACE        # ignore commands that start with space
setopt HIST_FIND_NO_DUPS        # ignore duplicates when searching
setopt HIST_REDUCE_BLANKS       # removes blank lines from history
setopt HIST_VERIFY              # show command with history expansion to user before running it

# Homebrew Python
if command -v brew >/dev/null 2>&1; then
  if _python_prefix=$(brew --prefix python 2>/dev/null); then
    if [[ -d "$_python_prefix/libexec/bin" ]]; then
      path=("$_python_prefix/libexec/bin" $path)
    fi
  fi
  unset _python_prefix
fi

# Keep PATH entries unique
typeset -U path PATH

# Set PATH to include  other standard locations
if [[ -d /usr/local/bin ]]; then
  PATH="/usr/local/bin:${PATH}"
fi
if [[ -d /usr/local/sbin ]]; then
  PATH="/usr/local/sbin:${PATH}"
fi
if [[ -d "${HOME}/.local/bin" ]] ; then
  PATH="${HOME}/.local/bin:${PATH}"
fi
if [[ -d "${HOME}/.bin" ]] ; then
  PATH="${HOME}/.bin:${PATH}"
fi
if [[ -d "${HOME}/bin" ]] ; then
  PATH="${HOME}/bin:${PATH}"
fi

# Load Starship prompt
if command -v starship >/dev/null 2>&1; then
  eval "$(starship init zsh)"
fi

# Set default editor
if command -v code >/dev/null 2>&1; then
  export VISUAL='code --wait'
  export EDITOR=$VISUAL
elif command -v vim >/dev/null 2>&1; then
  export VISUAL='vim'
  export EDITOR=$VISUAL
fi

# Load environment variables
# shellcheck disable=1090
if [[ -s "${HOME}/.env" ]]; then
  . "${HOME}/.env"
fi

# Load DEV environment variables
# shellcheck disable=1090
if [[ -s "${HOME}/Dev/.env" ]]; then
  . "${HOME}/Dev/.env"
fi

# Activate Dev Python venv
if [[ -r "$HOME/Dev/.venv/bin/activate" ]]; then
  source "$HOME/Dev/.venv/bin/activate"
fi

# Load .functions
# shellcheck disable=1090
if [[ -s "${HOME}/.functions" ]]; then
  . "${HOME}/.functions"
fi

# Load .aliases
# shellcheck disable=1090
if [[ -s "${HOME}/.aliases" ]]; then
  . "${HOME}/.aliases"
fi

# Added by LM Studio CLI (lms)
export PATH="$PATH:$HOME/.cache/lm-studio/bin"
# End of LM Studio CLI section
