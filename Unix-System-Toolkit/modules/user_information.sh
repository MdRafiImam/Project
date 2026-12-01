#!/bin/bash

# User Information Module

user_information() {

    while true
    do
        clear

        echo "================================"
        echo "       USER INFORMATION"
        echo "================================"
        echo
        echo "1. Show Current User"
        echo "2. Show User ID Information"
        echo "3. Show Logged-in Users"
        echo "4. Show User Groups"
        echo "5. Back to Main Menu"
        echo

        read -r -p "Enter your choice: " choice

        case "$choice" in

            1)
                clear
                echo "===== CURRENT USER ====="
                echo

                whoami

                echo
                read -r -p "Press Enter to continue..."
                ;;

            2)
                clear
                echo "===== USER ID INFORMATION ====="
                echo

                id

                echo
                read -r -p "Press Enter to continue..."
                ;;

            3)
                clear
                echo "===== LOGGED-IN USERS ====="
                echo

                who

                echo
                read -r -p "Press Enter to continue..."
                ;;

            4)
                clear
                echo "===== USER GROUPS ====="
                echo

                groups

                echo
                read -r -p "Press Enter to continue..."
                ;;

            5)
                return
                ;;

            *)
                echo "Invalid choice!"
                sleep 1
                ;;
        esac

    done
}
