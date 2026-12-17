#!/usr/bin/env bash

askYesNo(){
    # shellcheck disable=SC2034
    titles=("Yes" "No")
    # shellcheck disable=SC2034
    renderedRows="2"
    selectionToggle
        case $? in
        1) return 1 ;;
        2) return 2 ;;
        3) return 3 ;;
        100) return 1 ;;
        esac
        # shellcheck disable=SC2154
        # shellcheck disable=SC2034
        case $selectedRow in
        1) input="Y" ;;
        2) input="n" ;;
        esac
}