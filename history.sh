#!/usr/bin/env bash

history(){
    # shellcheck disable=SC2034
    if [[ ! -s history.txt ]]; then
    touch history.txt
    fi
    readarray -t titles < <(cat history.txt)
    # shellcheck disable=SC2034
    renderedRows=${#titles[@]}
    if [[ "$renderedRows" == "0" ]]; then
    echo "Your search history is empty!"
    return 100
    fi
    selectionToggle
    case $? in 
    1) return 1 ;;
    2) return 2 ;;
    3) return 3 ;;
    100) return 100 ;;
    esac
    # shellcheck disable=SC2034
    title=${titles[$((selectedRow - 1))]}
    getWikiPage

}