#!/usr/bin/env bash

checkCurlErrors(){
    # shellcheck disable=SC2034
    # shellcheck disable=SC2154
    curl -f -s -S -G -o /dev/null "https://${lang}.wikipedia.org/w/api.php" \
        --data-urlencode "action=query" \
        --data-urlencode "titles=$title" \
        --data-urlencode "format=json" \
        --data-urlencode "prop=extracts" \
        --data-urlencode "explaintext=1" \
        --data-urlencode "formatversion=2" \
        --max-time 5
    # shellcheck disable=SC2034
    curlResponse=$?
    echo "Checking connection with Wikipedia API servers..."
    case $curlResponse in
    0)
    echo "Connection successful"
    ;;
    6)
    echo "DNS server connection failed, please check your internet connection."
    ;;
    7)
    echo "Server/Port connection failed, the site may be offline. If it's online, please check your firewall."
    ;;
    22)
    echo "HTTP-error"
    ;;
    35)
    echo "SSL/TSL handshake failed. Certificates may have expired."
    ;;
    52)
    echo -e "Server sends \"null\". Your search may have no corresponding WikiPages."
    ;;
    56)
    echo "Your internet broke the connection. Please consider upgrading your Router, when it can't even search on Wikipedia."
    ;;
    *)
    echo "WTF, your error is not on my list, please search yourself after curl error number ($curlResponse)."
    ;;
    esac
}