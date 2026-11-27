#!/bin/bash

# 1. Check if the script is running with root privileges.
if [[ $UID -ne 0 ]]
then
	echo "Error: This script must be run as root."
	echo "Please run it using: sudo ./${0} <username> [comment]"
	exit 1
fi


# 2. Check if the user_name argument is provided.
if [[ $# -lt 1 ]]
then
	echo "Error: Username is required."	
	echo "Usage: ${0} <username> [comment]"
	exit 1
fi


# 3. Store the 1st argument as the user_name. 
user_name=$1


# 4. Validate the user_name.
if [[ ! "$user_name"  =~ ^[a-z0-9_-]+$ ]]
then
	echo "Error: Invalid username."
	echo "Username can contain only lowercase letters, numbers, hyphens, and underscores."
	exit 1
fi


# 5. Check if the user already exists.
if id "$user_name" &>/dev/null
then
	echo "Error: User '$user_name' already exists."
	exit 1
fi


# 6. Store the remaining arguments as the account comment.
shift
comment="$*"


# 7. Generate a temporary password.
password=$(date +%s%N)


# 8. Create the user and home directory.
if ! useradd -c "$comment" -m "$user_name"
then
	echo "Error: The account could not be created."
	exit 1
fi


# 9. Set the user's password.
# Using chpasswd for Amazon Linux compatibility.
if ! echo "$user_name:$password" | chpasswd
then
	echo "Error: Password could not be set."
	echo "Removing the created user..."

	if userdel -r "$user_name"
	then 
		echo "User '$user_name' removed successfully."
	else
		echo "Error: Could not remove user '$user_name'."
		echo "Manual cleanup may be required."
	fi

	exit 1
fi


# 10. Force the user to change the password on first login.
if ! chage -d 0 "$user_name"
then 
	echo "Error: Could not force password change."
	echo
	
	read -r -p "Continue without forcing a password change?(y/n):" choice
	
	if [[ "$choice" =~ ^[Yy]$ ]]
	then
		echo "Warning: Continuing without forced password change."
	else
		echo "Removing the created user..."
		
		if userdel -r "$user_name"
		then
			echo "User '$user_name' removed successfully."
		else
			echo "Error: Could not remove user '$user_name'."
			echo "Manual cleanup may be required."
		fi

		exit 1
	fi
fi

# 11. Display the username, password, and the hostname where the user was created.
echo
echo "==========================="
echo "       USER CREATED"
echo "==========================="
echo "Username: $user_name"
echo "Password: $password" 
echo "Hostname: $(hostname)"
echo "============================"
