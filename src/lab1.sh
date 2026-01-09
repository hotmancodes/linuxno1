#!/bin/bash

TMP_DIR="tmp" # You may need to change this for your local testing.

# 1. Create Directory Structure
# Create the main 'project' directory and its subdirectories: 'data', 'scripts', 'logs', and 'backup'.
echo "Creating directory structure..."
mkdir project
mkdir project/data
mkdir project/scripts
mkdir project/logs
mkdir project/backup

# 2. File Operations
# In the 'data' directory, create five text files and add some sample content to each.
echo "Creating files in the 'data' directory..."
echo "File 1 has a content and not empty" > project/data/file1.txt
echo "File2 does too" > project/data/file2.txt
echo "Content 3 so" > project/data/file3.txt
echo "Content 4" > project/data/file4.txt
echo "Content 5" > project/data/file5.txt


# Copy 'file1.txt' to the 'backup' directory.
echo "Copying 'file1.txt' to 'backup' directory..."
cp project/data/file1.txt project/backup/


# Rename 'file3.txt' to 'file3_renamed.txt'.
echo "Renaming 'file3.txt' to 'file3_renamed.txt'..."
mv project/data/file3.txt project/data/file3_renamed.txt

# Move 'file4.txt' and 'file5.txt' to the 'logs' directory. Force the move to avoid prompts.
echo "Moving 'file4.txt' and 'file5.txt' to 'logs' directory..."
mv -f project/data/file4.txt project/data/file5.txt project/logs/


# Delete 'file2.txt' from the 'data' directory.
echo "Deleting 'file2.txt' from 'data' directory..."
rm project/data/file2.txt

# 3. Directory Management
# List all files and directories within the 'project' directory with detailed information.
echo "Listing all files and directories with detailed information..."
ls -lR project/

# Display the total size of the 'data' and 'logs' directories.
echo "Displaying total size of 'data' and 'logs' directories..."
du -sh project/data project/logs

# Identify and display the 10 largest files and directories within the 'project' directory.
echo "Displaying the 10 largest files and directories in 'project'..."
du -a project/ | sort -rn | head -n 10

# 4. File Permissions and Ownership
# Set specific file permissions 644 for 'file1.txt' in the 'backup' directory.
echo "Setting file permissions 644 for 'file1.txt'..."
chmod 644 project/backup/file1.txt

# Set specific file permissions 644 for 'file3_renamed.txt' in the 'data' directory.
echo "Setting file permissions 644 for 'file3_renamed.txt'..."
chmod 644 project/data/file3_renamed.txt

# Change the ownership of 'file4.txt' in the 'logs' directory to another user and group (nobody:nogroup).
echo "Changing ownership of 'file4.txt'..."
sudo chown nobody:nogroup project/logs/file4.txt

# 5. Symbolic Links
# Create a symbolic link in the 'scripts' directory pointing to 'backup/file1.txt' in the 'backup' directory.
echo "Creating symbolic link 'file1_link.txt' in 'scripts' directory..."
ln -s ../backup/file1.txt project/scripts/file1_link.txt


# Manually verify that (use ls) the symbolic link has been created and points to the correct target.
echo "Verifying the symbolic link of file1.txt..."
ls -l project/scripts/

# 6. System Monitoring and Process Management
# Display the disk usage of the entire filesystem.
echo "Displaying disk usage of the filesystem..."
df -h

# List all running processes and specifically identify the process IDs related to Bash.
echo "Listing all running processes and finding PID of 'bash'..."
ps aux | grep bash

# 7. Automated Backup
# Create a compressed archive of the 'backup' directory and store it within the same directory.
# Use the current date to name the archive file.
echo "Creating a compressed archive of the 'backup' directory..."
tar -czvf project/backup/backup_$(date +%y-%m-%d).tar.gz project/backup/

# 9. Log Completion
# Create a log message indicating the completion of the assignment tasks and store it in a 'README.md' file inside the 'project' directory.
echo "Logging completion message..."
echo "assignment completed on $(date)" > project/README.md

# 10. Directory Existence Verification
# Add a verification step at the end of the script to check if the 'data' directory exists. If it doesn’t, the script should log an error message and exit.
if [ ! -d "project/data" ]; then
  echo "Error: data directory does not exist" >&2
  exit 1
else
  echo "Verification passed: data directory exists"
fi