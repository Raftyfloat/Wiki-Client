#!/usr/bin/env bash

menu(){
    clear
    echo -e "Welcome to execute shell!\nThis thing is UNBREAKABLE and very user friendly, instructions are on my README.md!\n"
    while true; do
    clear
    # shellcheck disable=SC2154
        titles=("Help with Commands" "Revert one Process" "Exit Custoom Cliente" "Change Language" "Get random wikiPage" "Your History" "Go to Home" "Your Bookmarks" "Bookmark last visited WikiPage")
        # shellcheck disable=SC2034
        renderedRows=${#titles[@]}
    echo -e "What do you want to do?\nPress Enter to select\n"
    selectionToggle
        case $? in
             1) return 1 ;;
             2) return 2 ;;
             3) return 3 ;;
             100) return 2 ;;
        esac
        # shellcheck disable=SC2154
        case $selectedRow in 
            1)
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
            2) 
            clear
            echo "Reverting one process..."
            return 1
            ;;
            3) 
            exit 0
            ;;
            4)
            clear
            echo -e "Please select your language:\n"
            titles=("German" "English" "Spanish" "French")
            # shellcheck disable=SC2034
            renderedRows="4"
            selectionToggle
            case $? in
                1) return 1 ;;
                2) return 2 ;; 
                3) return 3 ;;
                100) continue ;;
            esac
            case $selectedRow in
                1) lang="de" ;;
                2) lang="en" ;;
                3) lang="es" ;;
                4) lang="fr" ;;
            esac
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
            5)
            # shellcheck disable=SC2034
            title=$(curl -s -G "https://${lang}.wikipedia.org/w/api.php" \
                --data-urlencode "action=query" \
                --data-urlencode "format=json" \
                --data-urlencode "list=random" \
                --data-urlencode "rnnamespace=0" \
            | jq -r '.query.random[0].title')
            getWikiPage
            return 2
            ;;
            6)
            clear
            history
            case $? in 
            1) return 1 ;;
            2) return 2 ;;
            3) return 3 ;;
            100) continue ;;
            esac
            ;;
            7)
            return 3
            ;;
            8)
            clear
            bookmarks
            case $? in 
            1) return 1 ;;
            2) return 2 ;;
            3) return 3 ;;
            100) continue ;;
            esac
            ;;
            9)
            clear
            if [[ $title != "ERROR at title" ]]; then
            echo "${title}" >> bookmarks.txt
            echo -e "Saved WikiPage \"${title}\" in your bookmarks."
            else
            echo "You did NOT visit any WikiPages in that session. Yeah, I see you, little pentester!"
            fi
            ;;
            *)
            return 0
            ;;
        esac
        done
}