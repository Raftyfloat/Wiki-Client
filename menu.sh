#!/usr/bin/env bash

menu(){
    local selectedRow="1"
    # shellcheck disable=SC2154
    case "$input" in
        e)
        titles=("option 1" "option 2" "option 3")
        # shellcheck disable=SC2034
        renderedRows=${#titles[@]}

    echo -e "\033[?25l"
    echo -e "Welcome to execute shell!\nThis thing is UMBREAKABLE and very user friendly, instructions are on my README.md!\n"
    echo -e "What do you want to do?\nPress Enter to select\n"
    selectionToggle
        case $? in
             1) return 1 ;;
        esac
            title=${titles[$((selectedRow-1))]}
            echo "Your selected command is ${title}. Support for that command will come soon!"
            echo -e "\033[?25h"
            return 1
    ;;
    esac
}