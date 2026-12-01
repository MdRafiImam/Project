#!/bin/bash

# File Permission Module

file_permission() {

    while true
    do
        clear

        echo "================================"
        echo "       FILE PERMISSION"
        echo "================================"
        echo
        echo "1. Show File Permissions"
        echo "2. Change File Permission"
        echo "3. Show File Information"
        echo "4. Back to Main Menu"
        echo

        read -r -p "Enter your choice: " choice

        case "$choice" in

            1)
                clear
                echo "===== FILE PERMISSIONS ====="
                echo

                ls -l

                echo
                read -r -p "Press Enter to continue..."
                ;;

            2)
                clear
                echo "===== CHANGE PERMISSION ====="
                echo

                read -r -p "Enter file name: " filename

                if [[ -e "$filename" ]]; then

                    echo
                    echo "Permission examples:"
                    echo "644 = Owner read/write, others read"
                    echo "755 = Owner full, others read/execute"
                    echo "700 = Owner only"
                    echo

                    read -r -p "Enter permission (e.g. 644): " permission

                    if [[ "$permission" =~ ^[0-7]{3,4}$ ]]; then

                        chmod "$permission" "$filename"

                        if [[ $? -eq 0 ]]; then
                            echo "Permission changed successfully!"
                        else
                            echo "Permission change failed."
                        fi

                    else
                        echo "Invalid permission format!"
                    fi

                else
                    echo "File or directory not found!"
                fi

                echo
                read -r -p "Press Enter to continue..."
                ;;

            3)
                clear
                echo "===== FILE INFORMATION ====="
                echo

                read -r -p "Enter file name: " filename

                if [[ -e "$filename" ]]; then
                    ls -ld -- "$filename"
                    stat -- "$filename"
                else
                    echo "File or directory not found!"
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
