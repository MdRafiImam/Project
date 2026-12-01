#!/bin/bash

# Process Management Module

process_management() {

    while true
    do
        clear

        echo "================================"
        echo "      PROCESS MANAGEMENT"
        echo "================================"
        echo
        echo "1. Show Running Processes"
        echo "2. Show Windows Processes"
        echo "3. Terminate a Process"
        echo "4. Back to Main Menu"
        echo

        read -r -p "Enter your choice: " choice

        case "$choice" in

            1)
                clear
                echo "===== RUNNING PROCESSES ====="
                echo

                ps

                echo
                read -r -p "Press Enter to continue..."
                ;;

            2)
                clear
                echo "===== WINDOWS PROCESSES ====="
                echo

                ps -W

                echo
                read -r -p "Press Enter to continue..."
                ;;

            3)
                clear
                echo "===== TERMINATE PROCESS ====="
                echo

                read -r -p "Enter Process ID (PID): " pid

                if [[ "$pid" =~ ^[0-9]+$ ]]; then

                    echo
                    read -r -p "Are you sure? (y/n): " confirm

                    if [[ "$confirm" == "y" || "$confirm" == "Y" ]]; then
                        if kill -TERM "$pid" 2>/dev/null; then
                            echo "Termination signal sent."
                        else
                            echo "Unable to terminate process."
                            echo "Check PID and permissions."
                        fi
                    else
                        echo "Operation cancelled."
                    fi

                else
                    echo "Invalid PID!"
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
