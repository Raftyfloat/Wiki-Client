#!/usr/bin/env bash

# shellcheck source=config.sh
# shellcheck disable=SC1091
source "$(dirname "$0")/config.sh"

#functions
handleCommands(){
    if [[ $# == 1 ]]; then
    input=$1
    else
    read -r input
    fi 
    if [[ "$input" == /* ]]; then
    case "$input" in 
        "/help")
        echo -e "Welcome at the /help HQ! Here are some useful commands:\n\033[1;34m/help:\033[0m Get help with the commands.\n\033[1;34m/back:\033[0m Revert one process.\n\033[1;34m/exit:\033[0m Exit Custoom Cliente.\n\033[1;34m/lang language:\033[0m Change the language.\n\033[1;34m/random:\033[0m Get a random wikipedia page.\n"
        return 2
        ;;
        "/back")
        echo "Reverting one process..."
        return 1
        ;;
        "/exit")
        echo "Exiting..."
        exit 0
        ;;
        "/lang"*)
        lang="${input#/lang }"
        echo "Language set to: $lang."
        return 2
        ;;
        "/random")
        title=$(curl -s -G "https://${lang}.wikipedia.org/w/api.php" \
        --data-urlencode "action=query" \
        --data-urlencode "format=json" \
        --data-urlencode "list=random" \
        --data-urlencode "rnnamespace=0" \
        | jq -r '.query.random[0].title')
        getWikiPage
        return 2
        ;;
        *)
        return 0
        ;;
    esac
    fi
}

getWikiPage(){
 {
    curl -s -G "https://${lang}.wikipedia.org/w/api.php" \
    --data-urlencode "action=query" \
    --data-urlencode "titles=$title" \
    --data-urlencode "format=json" \
    --data-urlencode "prop=extracts" \
    --data-urlencode "explaintext=1" \
    --data-urlencode "formatversion=2" \
    | jq -r '.query.pages[0].extract' \
    |awk '/^=+/{
        match($0, /^(=+)/)
        depth = RLENGTH - 1
        tabs=""
        for (i = 0; i < depth; i++){
            tabs = tabs "\t"
        }
        print tabs "\033[1;34m" $0 "\033[0m"
        next
    }{
    print tabs $0
    }' \
    |fmt -s -w 200
    }|less -R
}

searchList(){
    search=$input
    echo "You tried to search about \"$search\". Here's the outcome:"
curl -s -G "https://${lang}.wikipedia.org/w/api.php" \
--data-urlencode "action=query" \
--data-urlencode "list=search" \
--data-urlencode "srsearch=$search" \
--data-urlencode "format=json" \
| jq -r \
    --arg blue $'\033[1;34m' \
    --arg reset $'\033[0m' \
     '.query.search[] 
     |"\($blue)Title:\($reset) \(.title)\n\($blue)Page-ID:\($reset) \(.pageid)\n\($blue)Length:\($reset) \(.size)\n\($blue)Preview:\($reset) \(.snippet)\n\($blue)Last time updated:\($reset) \(.timestamp)\n\n"'
echo "About what title would you like to know more?"
}

searchCheck(){
    title=$input
echo "You tried to visit the article with the title \"$title\". Here's the outcome:"
curl -s -G "https://${lang}.wikipedia.org/w/api.php" \
--data-urlencode "action=query" \
--data-urlencode "prop=info" \
--data-urlencode "titles=$title" \
--data-urlencode "format=json" \
| jq -r \
    --arg blue $'\033[1;34m' \
    --arg reset $'\033[0m' \
    '.query.pages[] 
    |"\($blue)Found article:\($reset) \(.title)\n\($blue)Language:\($reset) \(.pagelanguage)\n\($blue)Length:\($reset) \(.length)\n\($blue)Last time updated:\($reset) \(.touched)\n"'
}

#actual code
while true; do
echo -e "Hi!\nI am Elias Rochel aka. Raftyfloat!\nThank you for using my special program \"Custoom Cliente\"!"
echo "Just follow the instructions, to get help, just type \"/help\" instead of your search."
while true; do
echo "What do you want to search?"
    handleCommands
    case $? in
    1) 
    echo "You dumbass, what do you want? To escape the Matrix? I'm just gonna start again..."
    continue
    ;;
    2)
    continue
    ;;
    esac

while true; do
    searchList
    handleCommands 
    case $? in
    1)
    break
    ;;
    2)
    continue
    ;;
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
    1) 
    break
    ;;
    0)
    continue
    ;;
    2)
    continue
    ;;
    esac
    fi
    
elif [[ "$wantedToVisit" == "N" || "$wantedToVisit" == "n" ]]; then
echo "Okay, redirecting to title overview..."
break

else
handleCommands "$wantedToVisit"
case $? in
1) 
break
;;
0)
continue
;;
2)
continue
;;
esac

fi

            done
        done
    done
done
