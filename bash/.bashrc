# if not running interactively, don't do anything
# mainly guards against non-interactive script runs
[[ $- != *i* ]] && return

# Give ls and grep colors
alias ls="ls --color=auto"
alias grep="grep --color=auto"

alias l=ls
alias la="ls -a"
alias ll="ls -la"

exit_status_with_color() {
    local s=$?
    if (( s == 0 )); then
        printf '\001\e[38;5;82m\002%d' "$s"   # green
    else
        printf '\001\e[38;5;196m\002%d' "$s"  # red
    fi
}

# load ~/.pathrc if exist
# In future, it should be where paths go in
[ -f ~/.pathrc ] && . ~/.pathrc

# History management
# ignoreboth: ignorespace (commands starting with a space is not recorded) and ignoredups (commands that are identical with the one immediately before it is not recorded)
# erasedups (remove any older identical entries from history when the same one is run again)
HISTCONTROL=ignoreboth:erasedups
# append to ~/.bash_history when terminal closes instead of overwriting it
shopt -s histappend

# Change arrow up and down to cycle via history prefix, so I can type git and only cycle through past commands that start with git
bind '"\e[A": history-search-backward'
bind '"\e[B": history-search-forward'
# Make autocomplete ignore case
bind 'set completion-ignore-case on'

# load git-prompt.sh (for __git_ps1), won't check for file existence because the prompt will err without it regardless
. ~/git-prompt.sh

# custom prompt ;) overrides all the above prompts (what is this monstrosity:- https://bash-prompt-generator.org/)
PROMPT_COMMAND='PS1_CMD1=$(__git_ps1 " (git:%s)")'; PS1='\n\[\e[38;5;81m\]┌─[\[\e[0;1m\]\u\[\e[0m\]@\[\e[38;5;41m\]\H\[\e[38;5;81m\]]-\[\e[0m\](\w)${PS1_CMD1}\n\[\e[38;5;81m\]└─\[\e[38;5;214m\][\[\e[38;5;215m\]\T]\[\e[38;5;81m\]-($(exit_status_with_color)\[\e[38;5;81m\])-[\[\e[38;5;82m\]\\$\[\e[38;5;81m\]]\[\e[0m\] ' 
