#!/bin/bash
# System Information Module

system_information() {
    while true
    do
        clear
        echo "========================================="
        echo "           SYSTEM INFORMATION            "
        echo "========================================="
        echo "1. Show OS & Kernel Information"
        echo "2. Show Hostname & Architecture"
        echo "3. Show Current Date & Time"
        echo "4. Show System Uptime"
        echo "5. Show Current Working Directory"
        echo "6. Back to Main Menu"
        echo "========================================="
        read -r -p "Enter your choice: " choice

        case "$choice" in
            1)
                clear
                echo "===== OS & KERNEL INFORMATION ====="
                echo
                uname -a
                echo
                read -r -p "Press Enter to continue..."
                ;;
            2)
                clear
                echo "===== HOSTNAME & ARCHITECTURE ====="
                echo
                echo "Hostname: $(hostname)"
                echo "Machine Hardware: $(uname -m)"
                echo "Operating System: $(uname -o)"
                echo
                read -r -p "Press Enter to continue..."
                ;;
            3)
                clear
                echo "===== CURRENT DATE & TIME ====="
                echo
                date
                echo
                read -r -p "Press Enter to continue..."
                ;;
            4)
                clear
                echo "===== SYSTEM UPTIME ====="
                echo
                uptime 2>/dev/null || echo "Uptime command not supported in this Git Bash version."
                echo
                read -r -p "Press Enter to continue..."
                ;;
            5)
                clear
                echo "===== CURRENT WORKING DIRECTORY ====="
                echo
                pwd
                echo
                read -r -p "Press Enter to continue..."
                ;;
            6)
                return
                ;;
            *)
                echo "Invalid choice! Please try again."
                sleep 1
                ;;
        esac
    done
}