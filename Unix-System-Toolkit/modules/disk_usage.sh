#!/bin/bash

# Disk Usage Module

disk_usage() {

    while true
    do
        clear

        echo "================================"
        echo "          DISK USAGE"
        echo "================================"
        echo
        echo "1. Show Disk Space"
        echo "2. Show Current Directory Size"
        echo "3. Show Folder Size"
        echo "4. Back to Main Menu"
        echo

        read -r -p "Enter your choice: " choice

        case "$choice" in

            1)
                clear
                echo "===== DISK SPACE ====="
                echo

                df -h

                echo
                read -r -p "Press Enter to continue..."
                ;;

            2)
                clear
                echo "===== CURRENT DIRECTORY SIZE ====="
                echo

                du -sh .

                echo
                read -r -p "Press Enter to continue..."
                ;;

            3)
                clear
                echo "===== FOLDER SIZE ====="
                echo

                read -r -p "Enter folder path: " folder

                if [[ -d "$folder" ]]; then
                    du -sh "$folder"
                else
                    echo "Directory not found!"
                fi

                echo
                read -r -p "Press Enter to continue..."
                ;;

            4)
                return
                ;;

            *)
                echo "Invalid choice!"
                sleep 1
                ;;
        esac

    done
}
