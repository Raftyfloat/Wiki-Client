#!/usr/bin/env bash

menu(){
    local selectedRow="1"
    local section="1"
    # shellcheck disable=SC2154
    case $input in
        eee)
        renderedRows="12"
        titles=("option 1" "option 2" "option 3")

    echo -e "\033[?25l"
    echo -e "Welcome to execute shell!\nThis thing is UMBREAKABLE and very user friendly, instructions are on my README.md!\n"
    echo -e "What do you want to do?\nPress Enter to select\n"
    
    while true; do
        while [[ "$section" -le "$renderedRows" ]]; do
            if [[ "$section" == "$selectedRow" ]]; then
                echo -e " > \033[1;34m${titles[$((section - 1))]}\033[0m\033[K"
            else
                echo -e "   ${titles[$((section - 1))]}"
            fi
            section=$((section + 1))
        done
        section="1"

        read -r -s -n3 input
            if [[ "$input" == $'\e[A' && "$selectedRow" != "1" ]]; then
                selectedRow=$((selectedRow - 1))
            fi

            if [[ "$input" == $'\e[B' && "$selectedRow" != $((renderedRows)) ]]; then
                selectedRow=$((selectedRow + 1))
            fi
        if [[ "$input" == "" ]]; then
            #output
            # shellcheck disable=SC2034
            title=${titles[$((selectedRow-1))]}
            echo "Your selected command is ${title}. Support for that command will come soon!"
            echo -e "\033[?25h"
            break
        fi
        echo -e -n "\033[${renderedRows}A"
    done
        ;;
        dev)
        echo "Welcome, traveller. You now have advanced Settings enabled!"
        ;;
    esac
}