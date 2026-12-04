#!/bin/bash

file_management() {

    while true
    do
        clear

        echo "================================"
        echo "       FILE MANAGEMENT"
        echo "================================"
        echo
        echo "1. List Files"
        echo "2. Create Directory"
        echo "3. Create File"
        echo "4. Copy File"
        echo "5. Rename File"
        echo "6. Delete File"
        echo "7. Search File"
        echo "8. Back to Main Menu"
        echo

        read -r -p "Enter your choice: " choice

        case "$choice" in

            1)
                ls -lah
                read -r -p "Press Enter to continue..."
                ;;

            2)
                read -r -p "Directory name: " dirname
                mkdir -p -- "$dirname"
                echo "Directory created!"
                sleep 2
                ;;

            3)
                read -r -p "File name: " filename
                touch -- "$filename"
                echo "File created!"
                sleep 2
                ;;

            4)
                read -r -p "Source file: " sourcefile
                read -r -p "Destination: " destination
                cp -- "$sourcefile" "$destination"
                echo "File copied!"
                sleep 2
                ;;

            5)
                read -r -p "Old file name: " oldname
                read -r -p "New file name: " newname
                mv -- "$oldname" "$newname"
                echo "File renamed!"
                sleep 1
                ;;

            6)
                read -r -p "File or folder to delete: " filename
                if [[ -e "$filename" ]]; then
                    read -r -p "Are you sure you want to delete '$filename'? (y/n): " confirm
                    if [[ "$confirm" == "y" || "$confirm" == "Y" ]]; then
                        rm -rf -- "$filename"
                        echo "'$filename' deleted successfully!"
                    else
                        echo "Deletion cancelled."
                    fi
                else
                    echo "Error: '$filename' does not exist!"
                fi
                sleep 2
                ;;

            7)
                read -r -p "Search file name: " filename
                find . -type f -name "$filename"
                read -r -p "Press Enter to continue..."
                ;;

            8)
                return
                ;;

            *)
                echo "Invalid choice!"
                sleep 1
                ;;
        esac

    done
}
