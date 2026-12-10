source <(fzf --zsh)
eval "$(zoxide init zsh)"
eval "$(thefuck --alias)"

source /opt/homebrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
source "$SOURCE_PATH/priv/zsh-history-substring-search/zsh-history-substring-search.zsh"
source ~/source/git-cleanup-functions.zsh
