#!/usr/bin/env bash

askYesNo(){
    local selectedRow="0"
    echo -e "\033[?25l"
    while true; do

        if [[ "$selectedRow" == "0" ]]; then
            echo -e "\033[1;34mYes\033[0m <"
            echo "No"
    
        elif [[ "$selectedRow" == "1" ]]; then
            echo "Yes"
            echo -e "\033[1;34mNo\033[0m <"
        fi

        # shellcheck disable=SC2034
        read -r -s -n3 -t 0.01 input

        if [[ "$input" == $'\e[A' ]]; then
                selectedRow="0"
        fi

        if [[ "$input" == $'\e[B' ]]; then
                selectedRow="1"
        fi
        echo -e "\033[3A"
    done
}