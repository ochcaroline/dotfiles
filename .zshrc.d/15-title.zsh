function set_win_title(){
    if [[ $PWD == $HOME ]]; then
        echo -ne "\033]0; ~ $shell_name \007"
        return
    else
        echo -ne "\033]0; $(basename ${PWD/$HOME/~}) $shell_name \007"
    fi
}
precmd_functions+=(set_win_title)
