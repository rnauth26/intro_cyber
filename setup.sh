#!/bin/bash

# This script creates users, directories, and their file links.
#
# Username array
usernames=("atanaka" "alee" "rpatel")

# create the users by looping through the array
for username in "${usernames[@]}"
do

# Deletes everything in the home directories if they exist
sudo rm -rf /home/atanaka
sudo userdel atanaka
sudo useradd -m atanaka
sudo rm -rf /home/alee
sudo userdel alee
sudo useradd -m alee
sudo rm -rf /home/rpatel
sudo userdel rpatel
sudo useradd -m rpatel

echo "Deleted contents in the home directories" 

# Create homework and projects directories to each user 
sudo mkdir "/home/atanaka/homework"
sudo mkdir "/home/atanaka/projects"
sudo mkdir "/home/alee/homework"
sudo mkdir "/home/alee/projects"
sudo mkdir "/home/rpatel/homework"
sudo mkdir "/home/rpatel/projects"

echo "Created directories for users"

# Creates a file called 'homework1' to user 1's homework directory
sudo touch /home/atanaka/homework/homework1.txt

echo "My Answers" /home/atanaka/homework/homework1.txt

echo "Created the file to directory"

# Creates a hard link to user 2's directory from user 1's directory 
sudo ln /home/atanaka/homework/homework1.txt /home/alee/homework/homework1.txt

echo "Created hard link to user 2" 

# Creates a symbolic link to user 3's directory from user 1's directory 
sudo ln -s /home/atanaka/homework/homework1.txt /home/rpatel/homework/homework1.txt

echo "Created symbolic link to user 3" 

# Prints the contents of "homework1" to user 1
sudo cat /home/atanaka/homework/homework1.txt
# Prints the contents of "homework1" to user 2
sudo cat /home/alee/homework/homework1.txt
# Prints the contents of "homework1" to user 3
sudo cat /home/rpatel/homework/homework1.txt

echo "Printed the contents to users"
done

echo "Successfully created setup"