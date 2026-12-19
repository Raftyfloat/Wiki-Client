#!/usr/bin/env bash

bookmarks(){
    if [[ ! -s bookmarks.txt ]]; then 
        touch bookmarks.txt
    fi
    readarray -t titles < <(cat bookmarks.txt)
    # shellcheck disable=SC2034
    renderedRows=${#titles[@]}
    if [[ $renderedRows == 0 ]]; then 
        echo -e "Bookmarks start here\nBookmarks end here\n\nDo you see the mistake? Right, you don't have any bookmarks!"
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
    title=${titles[$(( selectedRow - 1))]}
}