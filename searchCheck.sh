#!/usr/bin/env bash

searchCheck(){
    # shellcheck disable=SC2154
    echo "You tried to visit the article with the title \"$title\". Here's the outcome:"
    # shellcheck disable=SC2154
    curl -s -G "https://${lang}.wikipedia.org/w/api.php" \
        --data-urlencode "action=query" \
        --data-urlencode "prop=info" \
        --data-urlencode "titles=$title" \
        --data-urlencode "format=json" \
    | jq -r \
        --arg blue $'\033[1;34m' \
        --arg reset $'\033[0m' \
    '.query.pages[] 
    |"\($blue)Found article:\($reset) \(.title)\n\($blue)Language:\($reset) \(.pagelanguage)\n\($blue)Length:\($reset) \(.length)\n\($blue)Last time updated:\($reset) \(.touched)\n"'
}