#!/usr/bin/env bash
selectionToggle(){
    echo -e "\033[?25l"
    selectedRow="1"
    while true; do
        section="1"
        # shellcheck disable=SC2154
        while [[ "$section" -le "$renderedRows" ]]; do
            if [[ "$section" == "$selectedRow" ]]; then
                echo -e " > \033[1;34m${titles[$((section - 1))]}\033[0m\033[K"
            else
                echo -e "   ${titles[$((section - 1))]}"
            fi
            section=$((section + 1))
        done
        section="1"

        read -r -s -n1 input
        if [[ "$input" == $'\e' ]]; then 
            read -r -s -n2 input
            if [[ "$input" == $'[A' && "$selectedRow" != "1" ]]; then
                selectedRow=$((selectedRow - 1))
            fi

            if [[ "$input" == $'[B' && "$selectedRow" != $((renderedRows)) ]]; then
                selectedRow=$((selectedRow + 1))
            fi

            if [[ "$input" == $'[C' && "$searchOffset" != 100 ]]; then #100 austauschen gegen actually den letzten wert, der existiert - 15 (also die anzeige) oder so, mein gehirn ist grad matsch yk yk
                searchOffset=$((searchOffset + 15))
                return 2
            fi

            if [[ "$input" == $'[D' && "$searchOffset" != 0 ]]; then
                searchOffset=$((searchOffset - 15))
                return 2
            fi
        elif [[ "$input" == "e" ]]; then
            menu
            case $? in
             1) return 1 ;;
             2) return 2 ;;
             3) return 3 ;;
            esac
        elif [[ "$input" == "h" ]]; then
            return 3
        elif [[ "$input" == "q" ]]; then
            return 100
        elif [[ "$input" == "i" ]]; then
            return 101
        fi
        if [[ "$input" == "" ]]; then
            echo -e "\033[?25h"
            break
        fi
        echo -e -n "\033[${renderedRows}A"
    done
}