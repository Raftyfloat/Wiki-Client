#!/usr/bin/env bash

askYesNo(){
    local selectedRow="0"
    echo -e "\033[?25l"
    while true; do

        if [[ "$selectedRow" == "0" ]]; then
            echo -e " > \033[1;34mYes\033[0m"
            echo "   No"
    
        elif [[ "$selectedRow" == "1" ]]; then
            echo "   Yes"
            echo -e " > \033[1;34mNo\033[0m"
        fi
        echo -e "\nPress Enter to select"
        # shellcheck disable=SC2034
        read -r -s -n1 input

        if [[ "$input" == $'\e' ]]; then
            read -r -s -n2 input

            if [[ "$input" == $'[A' ]]; then
                selectedRow="0"
            fi

            if [[ "$input" == $'[B' ]]; then
                selectedRow="1"
            fi
        fi

        if [[ "$input" == "" ]]; then
            if [[ "$selectedRow" == "0" ]]; then
                input="Y"
            else
                input="n"
            fi
            echo -e "\033[?25h"
            break
        fi 
        echo -e -n "\033[4A"
    done
}