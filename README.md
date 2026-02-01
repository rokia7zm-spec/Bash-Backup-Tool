# Smart Backup & Cleanup Script
A professional Bash script designed to automate file backups and manage disk space by cleaning up old archives.

## Features
- **Automated Archiving:** Compresses source files into `.tar.gz` format.
- **Dynamic Naming:** Uses timestamps for unique backup versions.
- **Error Handling:** Verifies the success of the backup process.
- **Auto-Cleanup:** Automatically deletes backups older than 7 days to save space.

## How to use
1. Clone the repo.
2. Grant execution permission: `chmod +x backup.sh`
3. Run the script: `./backup.sh`
