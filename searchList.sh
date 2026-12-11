#!/usr/bin/env bash

searchList(){
    local selectedRow="1"
    local section="1"
    clear
    # shellcheck disable=SC2154
    echo -e "You searched about \"$search\":\n"
    # shellcheck disable=SC2154
    # shellcheck disable=SC2034
    curlResponse=$(curl -f -s -G "https://${lang}.wikipedia.org/w/api.php" \
        --data-urlencode "action=query" \
        --data-urlencode "list=search" \
        --data-urlencode "srsearch=$search" \
        --data-urlencode "format=json" \
        --max-time 3 )
    checkCurlErrors $?
        case $? in
            1) return 1 ;;
        esac
    echo "$curlResponse" \
    | jq -e '.query.search
    | length == 0' > /dev/null
    case $? in 
        0) 
        echo -e "You!\nYeah, you! You got it.\nWikipedia doesn't know the answer to your search. It is... bluffed!\nI advise you to work in the cybersecurity branche.\nNevermind, just search after another thing. Or change your language with /lang.\nBoth works."
        return 1
    esac

    renderedRows=$(echo "$curlResponse" \
    | jq -r '.query.search
    | length')
    readarray -t titles < <(
    echo "$curlResponse" \
    |jq -r '.query.search[].title'
    )

    echo -e "\033[?25l"
    echo -e "About what title would you like to know more?\nPress Enter to select\n"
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
<<<<<<< HEAD
            menu
=======
            menu 
>>>>>>> 901ea4e8dee374fdcfed393878deec2cc29e5256
        if [[ "$input" == "" ]]; then
            #output
            # shellcheck disable=SC2034
            title=$(echo "$curlResponse" | jq -r --arg row "$selectedRow" '.query.search[($row | tonumber-1)].title')
            echo -e "\033[?25h"
            break
        fi
        echo -e -n "\033[${renderedRows}A"
    done
}