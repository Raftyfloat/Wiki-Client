#!/usr/bin/env bash

searchCheck(){
    clear
    # shellcheck disable=SC2154
    echo -e "You tried to visit \"$title\":\n"
    # shellcheck disable=SC2154
    curlResponse=$(curl -f -s -G "https://${lang}.wikipedia.org/w/api.php" \
        --data-urlencode "action=query" \
        --data-urlencode "prop=info" \
        --data-urlencode "titles=$title" \
        --data-urlencode "format=json" \
        --max-time 3 )
    checkCurlErrors $?
        case $? in
            1) return 1 ;;
        esac
    echo "$curlResponse" \
    | jq -r \
        --arg blue $'\033[1;34m' \
        --arg reset $'\033[0m' \
    '.query.pages[] 
    |"\($blue)Found article:\($reset) \(.title)\n\($blue)Language:\($reset) \(.pagelanguage)\n\($blue)Length:\($reset) \(.length)\n\($blue)Last time updated:\($reset) \(.touched)\n"'
}