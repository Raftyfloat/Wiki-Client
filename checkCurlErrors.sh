#!/usr/bin/env bash

checkCurlErrors(){
    local errorCode=$1
    echo "Checking connection with Wikipedia API servers..."
    case $errorCode in
        0)
        echo -e "Connection successful\n"
        return 0
        ;;
        6)
        echo -e "DNS server connection failed, please check your internet connection.\nYou also may have typed /lang \"language\" wrong.\n"
        return 1
        ;;
        7)
        echo -e "Server/Port connection failed, the site may be offline. If it's online, please check your firewall.\n"
        return 1
        ;;
        22)
        echo -e "HTTP-error\n"
        return 1
        ;;
        28)
        echo -e "Timeout. You may have bad or no internet.\n"
        return 1
        ;;
        35)
        echo -e "SSL/TLS handshake failed. Certificates may have expired.\n"
        return 1
        ;;
        52)
        echo -e "Server sends \"null\". Your search may have no corresponding WikiPages.\n"
        return 1
        ;;
        56)
        echo -e "Your internet broke the connection. Please consider upgrading your Router, when it can't even search on Wikipedia.\n"
        return 1
        ;;
        *)
        echo -e "WTF, your error is not on my list, please search yourself after curl error number ($errorCode).\n"
        return 1
        ;;
    esac
}