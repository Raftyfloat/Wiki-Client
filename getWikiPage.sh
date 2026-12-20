#!/usr/bin/env bash

getWikiPage(){
 {
    clear
    # shellcheck disable=SC2154
    curlResponse=$(curl -f -s -G "https://${lang}.wikipedia.org/w/api.php" \
        --data-urlencode "action=query" \
        --data-urlencode "titles=$title" \
        --data-urlencode "format=json" \
        --data-urlencode "prop=extracts" \
        --data-urlencode "explaintext=1" \
        --data-urlencode "formatversion=2" \
        --max-time 3 )
    checkCurlErrors $?
        case $? in
            1) return 1 ;;
        esac
    echo "$curlResponse" \
    | jq -r '.query.pages[0].extract' \
    |awk '/^=+/{
        match($0, /^(=+)/)
        depth = RLENGTH - 1
        tabs=""
        for (i = 0; i < depth; i++){
            tabs = tabs "\t"
        }
        print tabs "\033[1;34m" $0 "\033[0m"
        next
    }{
        print tabs $0
    }' \
    |fmt -s -w 200
    }|less -R
}