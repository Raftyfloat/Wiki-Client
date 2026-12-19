#!/usr/bin/env bash

bookmarks(){
    while true; do
    echo -e "Your Bookmarks:\n"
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
        0) break ;;
        1) return 1 ;;
        2) return 2 ;;
        3) return 3 ;;
        100) return 100 ;;
        101)
        while true; do
            echo "What would you want to delete?"
            readarray -t titles < <(cat history.txt)
            # shellcheck disable=SC2034
            renderedRows=${#titles[@]}
            if [[ "$renderedRows" == "0" ]]; then
                echo "They're all gone...forever..."
                return 100
            fi
            selectionToggle
            case $? in
                1) return 1 ;;
                2) return 2 ;;
                3) return 3 ;;
                100) break ;;
                101) break ;;
                0)
                    # shellcheck disable=SC2154
                    sed -i "${selectedRow}d" "bookmarks.txt"
                ;;
            esac
            done
        ;;
    esac

    done
    # shellcheck disable=SC2034
    title=${titles[$((selectedRow - 1))]}
    getWikiPage
}