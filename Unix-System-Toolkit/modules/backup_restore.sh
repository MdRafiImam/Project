#!/bin/bash
# Backup & Restore Module

backup_restore() {
    mkdir -p backup logs

    while true
    do
        clear
        echo "========================================="
        echo "            BACKUP & RESTORE             "
        echo "========================================="
        echo "1. Create Backup (File or Folder)"
        echo "2. List All Backups"
        echo "3. Restore a Backup"
        echo "4. View Backup Logs"
        echo "5. Back to Main Menu"
        echo "========================================="
        read -r -p "Enter your choice: " choice

        case "$choice" in
            1)
                clear
                echo "===== CREATE BACKUP ====="
                echo
                read -r -p "Enter file or folder name to backup: " target

                if [[ -e "$target" ]]; then
                    timestamp=$(date +"%Y%m%d_%H%M%S")
                    clean_name=$(basename "$target")
                    backup_file="backup/${clean_name}_${timestamp}.tar.gz"

                    tar -czf "$backup_file" "$target" 2>/dev/null

                    if [[ $? -eq 0 ]]; then
                        echo "Backup created successfully: $backup_file"
                        echo "[$(date)] BACKUP CREATED: $target -> $backup_file" >> logs/backup.log
                    else
                        echo "Backup failed!"
                    fi
                else
                    echo "Error: '$target' does not exist!"
                fi
                echo
                read -r -p "Press Enter to continue..."
                ;;
            2)
                clear
                echo "===== AVAILABLE BACKUPS ====="
                echo
                if [ -z "$(ls -A backup)" ]; then
                    echo "No backups found in backup/ directory."
                else
                    ls -lh backup/
                fi
                echo
                read -r -p "Press Enter to continue..."
                ;;
            3)
                clear
                echo "===== RESTORE BACKUP ====="
                echo
                if [ -z "$(ls -A backup)" ]; then
                    echo "No backups available to restore."
                else
                    echo "Available backup files:"
                    ls -1 backup/
                    echo
                    read -r -p "Enter exact backup file name (e.g. hello.txt_2026...tar.gz): " bfile

                    if [[ -f "backup/$bfile" ]]; then
                        read -r -p "Enter directory to restore into (press Enter for current directory '.'): " dest
                        dest=${dest:-.}
                        mkdir -p "$dest"

                        tar -xzf "backup/$bfile" -C "$dest" 2>/dev/null

                        if [[ $? -eq 0 ]]; then
                            echo "Backup restored successfully into '$dest'!"
                            echo "[$(date)] RESTORED: backup/$bfile -> $dest" >> logs/backup.log
                        else
                            echo "Restore failed!"
                        fi
                    else
                        echo "Error: Backup file 'backup/$bfile' not found!"
                    fi
                fi
                echo
                read -r -p "Press Enter to continue..."
                ;;
            4)
                clear
                echo "===== BACKUP ACTIVITY LOGS ====="
                echo
                if [[ -f "logs/backup.log" ]]; then
                    cat logs/backup.log
                else
                    echo "No backup logs recorded yet."
                fi
                echo
                read -r -p "Press Enter to continue..."
                ;;
            5)
                return
                ;;
            *)
                echo "Invalid choice! Please try again."
                sleep 1
                ;;
        esac
    done
}