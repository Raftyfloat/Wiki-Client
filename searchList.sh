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
        --max-time 3 )
    checkCurlErrors $?
        case $? in
            1) return 1 ;;
        esac
    echo "$curlResponse" \
    | jq -r \
        --arg blue $'\033[1;34m' \
        --arg reset $'\033[0m' \
     '.query.search[] 
     |"\($blue)Title:\($reset) \(.title)\n\($blue)Page-ID:\($reset) \(.pageid)\n\($blue)Length:\($reset) \(.size)\n\($blue)Preview:\($reset) \(.snippet)\n\($blue)Last time updated:\($reset) \(.timestamp)\n\n"'
    echo "About what title would you like to know more?"
}