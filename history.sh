#!/usr/bin/env bash

history(){
    while true; do
    clear
    echo "Your History:"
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
        0) break ;;
        1) return 1 ;;
        2) return 2 ;;
        3) return 3 ;;
        100) return 100 ;;
        101) 
            while true; do
            clear
            echo "What would you want to delete?"
            readarray -t titles < <(cat history.txt)
            # shellcheck disable=SC2034
            renderedRows=${#titles[@]}
            if [[ "$renderedRows" == "0" ]]; then
                echo "What did you delete? SAY IT. Did it begin with P? Nevermind..."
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
                    sed -i "${selectedRow}d" "history.txt"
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