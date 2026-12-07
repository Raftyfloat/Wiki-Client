#!/usr/bin/env bash

# shellcheck source=handleCommands.sh
# shellcheck source=config.sh
# shellcheck source=getWikiPage.sh
# shellcheck source=searchList.sh
# shellcheck source=searchCheck.sh

# shellcheck disable=SC1091
source "$(dirname "$0")/config.sh"
source "$(dirname "$0")/handleCommands.sh"
source "$(dirname "$0")/getWikiPage.sh"
source "$(dirname "$0")/searchList.sh"
source "$(dirname "$0")/searchCheck.sh"

while true; do
    echo -e "Hi!\nI am Elias Rochel aka. Raftyfloat!\nThank you for using my special program \"Custoom Cliente\"!"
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

        while true; do
            searchList
            handleCommands
            case $? in
                1) break ;;
                2) continue ;;
            esac
            searchCheck

            while true; do
                echo "Is that the article you want to visit? (Y/n)"
                read -r wantedToVisit

                if [[ "$wantedToVisit" == "Y" || "$wantedToVisit" == "y" ]]; then
                    getWikiPage
                    echo "Do you want to search after another thing? (Y/n)"
                    read -r wantedToVisit

                    if [[ "$wantedToVisit" == "Y" || "$wantedToVisit" == "y" ]]; then
                        break 2

                    elif [[ "$wantedToVisit" == "N" || "$wantedToVisit" == "n" ]]; then
                        exit 0

                    else
                        handleCommands "$wantedToVisit"
                        case $? in
                            1) break ;;
                            0) continue ;;
                            2) continue ;;
                        esac
                    fi
    
                elif [[ "$wantedToVisit" == "N" || "$wantedToVisit" == "n" ]]; then
                    echo "Okay, redirecting to title overview..."
                    break
                    
                else
                    handleCommands "$wantedToVisit"
                    case $? in
                        1) break ;;
                        0) continue ;;
                        2) continue ;;
                    esac
                fi
            done
        done
    done
done
