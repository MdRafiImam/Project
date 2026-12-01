#!/bin/bash
# Unix-Based System Administration Toolkit

# Load modules
source modules/file_management.sh
source modules/process_management.sh
source modules/disk_usage.sh
source modules/user_information.sh
source modules/file_permission.sh
source modules/system_information.sh
source modules/backup_restore.sh

# Main Menu
main_menu() {

    while true
    do
        clear

        echo "=========================================="
        echo "     UNIX SYSTEM ADMINISTRATION TOOLKIT"
        echo "=========================================="
        echo
        echo "1. File Management"
        echo "2. Process Management"
        echo "3. Disk Usage"
        echo "4. User Information"
        echo "5. File Permission"
        echo "6. System Information"
        echo "7. Backup & Restore"
        echo "8. Exit"
        echo
        echo "=========================================="

        read -r -p "Enter your choice: " choice

        case "$choice" in

            1)
                file_management
                ;;

            2)
                process_management
                ;;

            3)
                disk_usage
                ;;

            4)
                user_information
                ;;

            5)
                file_permission
                ;;

            6)
                system_information
                ;;

            7)
                backup_restore
                ;;

            8)
                echo "Thank you for using Unix Toolkit!"
                exit 0
                ;;

            *)
                echo "Invalid choice!"
                sleep 2
                ;;
        esac

    done
}

# Start Program
main_menu
