#!/usr/bin/env bash

searchList(){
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
        --data-urlencode "sroffset=$searchOffset" \
        --data-urlencode "srlimit=$searchLimit" \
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
        clear
        echo -e "You!\nYeah, you! You got it.\nWikipedia doesn't know the answer to your search. It is... bluffed!\nI advise you to work in the cybersecurity branche.\nNevermind, just search after another thing. Or change your language at /e.\nBoth works."
        return 1
    esac

    # shellcheck disable=SC2034
    renderedRows=$(echo "$curlResponse" \
    | jq -r '.query.search
    | length')
    # shellcheck disable=SC2034
    readarray -t titles < <(
    echo "$curlResponse" \
    |jq -r '.query.search[].title'
    )
    echo -e "About what title would you like to know more?\nPress Enter to select\n"
    selectionToggle
        case $? in
             1) return 1 ;;
             2) return 2 ;;
             3) return 3 ;;
             100) return 1 ;;
        esac
            # shellcheck disable=SC2034
            # shellcheck disable=SC2154
            title=$(echo "$curlResponse" | jq -r --arg row "$selectedRow" '.query.search[($row | tonumber-1)].title')
}