#!/usr/bin/env bash

# shellcheck source=handleCommands.sh
# shellcheck source=config.sh
# shellcheck source=getWikiPage.sh
# shellcheck source=searchList.sh
# shellcheck source=searchCheck.sh

# shellcheck disable=SC1091
source "$(dirname "$0")/variables.sh"
source "$(dirname "$0")/handleCommands.sh"
source "$(dirname "$0")/getWikiPage.sh"
source "$(dirname "$0")/searchList.sh"
source "$(dirname "$0")/searchCheck.sh"
source "$(dirname "$0")/askYesNo.sh"
source "$(dirname "$0")/checkCurlErrors.sh"
source "$(dirname "$0")/menu.sh"
source "$(dirname "$0")/selectionToggle.sh"

while true; do
    echo -e "Hi!\nI am Elias Rochel aka. Raftyfloat!\nThank you for using my special program Custoom Cliente aka. Wiki Client!"
    echo "Just follow the instructions, to get help, just type \"/help\" instead of your search."

    while true; do
        echo "What do you want to search?"
        handleCommands
        case $? in
            1) 
            echo "You dumbass, what do you want? To escape the Matrix? I'm just gonna start again..."
            continue ;;
            2) continue ;;
        esac
        # shellcheck disable=SC2154
        # shellcheck disable=SC2034
        search=$input

        while true; do
            searchList
            case $? in
                1) break ;;
                2) continue ;;
            esac
            while true; do
            searchCheck
            case $? in
                1) break ;;
            esac
                echo "Is that the article you want to visit?"
                askYesNo
                case $? in
                    1) break ;;
                    2) continue ;;
                esac

                if [[ "$input" == "Y" ]]; then
                    getWikiPage
                    case $? in
                        1) break 2
                    esac
                    clear
                    echo "Do you want to search after another thing?"
                    askYesNo
                    case $? in
                        1) break ;;
                        2) continue ;;
                    esac

                    if [[ "$input" == "Y" ]]; then
                        clear
                        break 2

                    elif [[ "$input" == "n" ]]; then
                        exit 0

                    else
                        continue
                    fi
    
                elif [[ "$input" == "n" ]]; then
                    echo "Okay, redirecting to title overview..."
                    break

                else
                    continue
                fi
            done
        done
    done
done
