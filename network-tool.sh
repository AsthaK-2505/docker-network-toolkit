#!/bin/bash

LOG_FILE="logs/network.log"

log_command() {
    echo "[$(date)] $1" >> "$LOG_FILE"
}

pause() {
    echo ""
    read -p "Press Enter to continue..."
}

while true
do
    clear

    echo "     Dockerized Network Monitoring Tool"
    echo ""
    echo "1. Ping a Host"
    echo "2. DNS Lookup"
    echo "3. Traceroute"
    echo "4. Exit"
    echo ""

    read -p "Choose an option: " choice

    case $choice in

    1)

        read -p "Enter hostname/IP: " host

        echo ""

        ping -c 4 "$host"

        log_command "Ping executed for $host"

        pause
        ;;

    2)

        read -p "Enter domain: " domain

        echo ""

        nslookup "$domain"

        log_command "DNS lookup for $domain"

        pause
        ;;

    3)

        read -p "Enter hostname/IP: " host

        echo ""

        traceroute "$host"

        log_command "Traceroute for $host"

        pause
        ;;

    4)

        echo "Goodbye."

        exit
        ;;

    *)

        echo "Invalid Choice"

        sleep 2
        ;;

    esac

done
