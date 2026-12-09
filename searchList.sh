#!/usr/bin/env bash

searchList(){
    local selectedRow="1"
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

    echo -e "\033[?25l"
    echo -e "About what title would you like to know more?\nPress Enter to select\n"
    while true; do
        # shellcheck disable=SC2034
        echo "$curlResponse" \
        | jq -r \
        '.query.search[] 
        |"\(.title)"' \
        |awk -v selectedRow="$selectedRow" 'BEGIN {
            section = 1
        }{
            if (selectedRow == section) {
                print " > " "\033[1;34m" $0 "\033[0m" "\033[K"
            } else {
                print "   " $0 "\033[K"
            }
                section++
                next
            }{
                print "   " $0 "\033[K"
            }'

        read -r -s -n1 input

        if [[ "$input" == $'\e' ]]; then
            read -r -s -n2 input

            if [[ "$input" == $'[A' && "$selectedRow" != "1" ]]; then
                selectedRow=$((selectedRow - 1))
            fi

            if [[ "$input" == $'[B' && "$selectedRow" != $((renderedRows)) ]]; then
                selectedRow=$((selectedRow + 1))
            fi
        fi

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