#!/usr/bin/env bash

handleCommands(){
     
    read -r input
    case "$input" in
    "")
            echo "You can't just search after nothing! Try again:"
            return 2
            ;;
    esac
    if [[ "$input" == /* ]]; then
        case "$input" in 

            "/help")
            clear
            echo -e "Welcome at the help HQ!\n\n\
            Slash commands:\n\
            \033[1;34m/help:\033[0m Get help with the commands.\n\
            \033[1;34m/back:\033[0m Revert one process.\n\
            \033[1;34m/exit:\033[0m Exit Custoom Cliente.\n\
            \033[1;34m/lang \"language\":\033[0m Change the language.\n\
            \033[1;34m/random:\033[0m Get a random wikipedia page.\n\n\
            Slash commands were discontinued. Use /e in the search bar to use the new menu and new commands.\n\n\
            Selection list commands:\n\
            \033[1;34mq:\033[0m Revert one process.\n\
            \033[1;34mh:\033[0m Go back to the ALMIGHTY search bar!\n\
            \033[1;34me:\033[0m Like I introduced to you, it opens this menu.\n\
            Selection list commands are one letter commands, that are used in selection lists. They INSTANTLY perform action, so use them with care!\n\n\
            Press enter to continue"
            # shellcheck disable=SC2034
            read -r dummy
            return 2
            ;;

            "/back")
            echo "Reverting one process..."
            clear
            return 1
            ;;

            "/exit")
            echo "Exiting..."
            exit 0
            ;;

            "/lang"*)
            clear
            lang="${input#/lang }"
            # shellcheck disable=SC2034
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
                1) return 2 ;;
            esac
            echo -e "Language set to: $lang.\nPress Enter to continue"
            # shellcheck disable=SC2034
            read -r dummy
            return 2
            ;;

            "/random")
            # shellcheck disable=SC2034
            title=$(curl -s -G "https://${lang}.wikipedia.org/w/api.php" \
                --data-urlencode "action=query" \
                --data-urlencode "format=json" \
                --data-urlencode "list=random" \
                --data-urlencode "rnnamespace=0" \
            | jq -r '.query.random[0].title')
            getWikiPage
            clear
            return 2
            ;;
            "/e")
            menu
            case $? in
            1) return 1 ;;
            2) return 2 ;;
            esac
            ;;
            *)
            return 0
            ;;
        esac
    fi
}