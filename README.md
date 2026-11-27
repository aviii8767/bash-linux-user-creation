# Bash Linux User Creation

A Bash script to automate Linux user creation, temporary password assignment, and first-login password change enforcement.

![Language](https://img.shields.io/badge/Language-Bash-4EAA25?logo=gnubash&logoColor=white)
![Platform](https://img.shields.io/badge/Platform-Linux-FCC624?logo=linux&logoColor=black)

## Overview

Bash Linux User Creation is a command-line automation project that simplifies Linux user account creation.

Manually creating a Linux user involves multiple administrative commands for account creation, password assignment, and password expiration configuration. This script combines these operations into a single executable Bash script with input validation and error handling.

The script creates a Linux user, automatically creates their home directory, assigns a generated temporary password, and attempts to force a password change at the next applicable login.

It also implements rollback handling when password assignment fails and provides an interactive choice if password expiration configuration fails.

This project is intended for:

- Linux beginners learning Bash scripting.
- System administrators practising user account management.
- Cloud and DevOps learners working with Linux servers.
- Developers interested in Linux administration automation.

## Key Features

- **Root Privilege Validation:** Ensures the script runs with root privileges.
- **Username Validation:** Accepts lowercase letters, numbers, hyphens, and underscores.
- **Duplicate User Detection:** Checks whether the requested username already exists.
- **Optional Account Comment:** Accepts an optional comment for the user account.
- **Automatic Home Directory Creation:** Uses `useradd -m` to create the user's home directory.
- **Temporary Password Generation:** Generates a temporary password using the system date and time.
- **Password Assignment:** Uses `chpasswd` to assign the generated password.
- **First Login Password Change:** Uses `chage -d 0` to force a password change at the next applicable login.
- **Error Handling:** Checks whether important Linux commands execute successfully.
- **Rollback on Password Failure:** Attempts to remove the newly created account if password assignment fails.
- **Interactive Error Handling:** Allows the administrator to continue without forced password change or roll back account creation if password expiration configuration fails.
- **Account Information:** Displays the username, generated password, and hostname after execution.

## Tech Stack

| Technology / Tool | Purpose |
|---|---|
| Bash | Main scripting language |
| Linux | Operating system and user administration |
| Amazon Linux 2023 | Development and testing environment |
| AWS EC2 | Linux server environment |
| `useradd` | Creates Linux user accounts |
| `chpasswd` | Assigns user passwords |
| `chage` | Configures password expiration |
| `userdel` | Removes accounts during rollback |
| `id` | Checks whether a user exists |
| `hostname` | Displays the system hostname |
| Git | Version control |
| GitHub | Source code hosting |

## Architecture

The project follows a straightforward command-line execution flow.

The administrator executes the Bash script with a username and an optional account comment. The script validates the input, checks existing accounts, and invokes Linux user-management utilities.

### Execution Flow

```text
             Administrator
                   |
                   v
           Execute Bash Script
                   |
                   v
           Check Root Privileges
                   |
                   v
           Validate User Input
                   |
                   v
           Check Existing User
                   |
                   v
        Generate Temporary Password
                   |
                   v
        Create User and Home Directory
                   |
                   v
                Set Password
                   |
              +----+----+
              |         |
           Success    Failure
              |         |
              v         v
          Configure   Rollback
          Password    User Account
          Expiration
              |
         +----+----+
         |         |
      Success   Failure
         |         |
         |     Ask Administrator
         |         |
         |      +--+--+
         |      |     |
         |   Continue Rollback
         |      |     |
         +------+     |
                |     |
                v     v
          Display    Exit
          Account
          Details
```

### Main Components

- **Bash Script:** Handles input, validation, execution flow, and error handling.
- **Linux User Management Utilities:** Perform account creation, password assignment, expiration configuration, and account deletion.
- **Linux Operating System:** Stores and manages user account information.

## Project Structure

```text
bash-linux-user-creation/
│
├── create-user.sh    # Main Bash script for Linux user creation
└── README.md         # Project documentation
```

## Prerequisites

Before running the script, ensure the following are available:

- Linux operating system.
- Bash shell.
- Root privileges or sudo access.
- `useradd` command.
- `chpasswd` command.
- `chage` command.
- `userdel` command.
- `id` command.
- `hostname` command.

The project was developed and tested on Amazon Linux 2023 running on an AWS EC2 instance.

## Installation and Setup

### 1. Clone the Repository

```bash
git clone https://github.com/aviii8767/bash-linux-user-creation.git
```

### 2. Navigate to the Project Directory

```bash
cd bash-linux-user-creation
```

### 3. Give Execute Permission

```bash
chmod +x create-user.sh
```

### 4. Verify Script Syntax

```bash
bash -n create-user.sh
```

No output indicates that Bash did not detect syntax errors.

### 5. Execute the Script

Run the script with root privileges:

```bash
sudo ./create-user.sh <username> [comment]
```

No environment variables or API keys are required.

## Usage

### Syntax

```bash
sudo ./create-user.sh <username> [comment]
```

| Argument | Required | Description |
|---|---|---|
| `username` | Yes | Username for the new Linux account |
| `comment` | No | Optional account comment |

### Example 1: Create a User with a Comment

```bash
sudo ./create-user.sh avishkar Cloud Engineer
```

The script interprets the arguments as:

```text
Username: avishkar
Comment: Cloud Engineer
```

### Example 2: Create a User Without a Comment

```bash
sudo ./create-user.sh avishkar
```

### Sample Successful Output

```text
===========================
       USER CREATED
===========================
Username: avishkar
Password: <generated-password>
Hostname: ip-xxx-xx-x-xx.ap-south-1.compute.internal
============================
```

The generated password will be different for each execution.

### Error Handling Examples

**1. Running without root privileges**

```text
Error: This script must be run as root.
Please run it using: sudo ./create-user.sh <username> [comment]
```

**2. Invalid username**

```text
Error: Invalid username.
Username can contain only lowercase letters, numbers, hyphens, and underscores.
```

**3. Existing username**

```text
Error: User 'avishkar' already exists.
```

**4. Password assignment failure**

The script attempts to remove the newly created user and exits with an error.

**5. Password expiration configuration failure**

The script asks the administrator:

```text
Error: Could not force password change.

Continue without forcing a password change? (y/n):
```

- Enter `y` to continue without the forced password change.
- Enter `n` to remove the newly created account and exit.

## Verification

After creating an account, you can verify it using the following Linux commands.

### Check User Information

```bash
id avishkar
```

### Check Home Directory

```bash
ls -ld /home/avishkar
```

### Check Password Expiration Information

```bash
sudo chage -l avishkar
```

### Check Account Information

```bash
getent passwd avishkar
```

Replace `avishkar` with the username you created.

## API Documentation

This project does not expose any API endpoints.

It is a standalone Bash command-line utility that interacts directly with Linux system administration commands.

## Deployment

This project does not require a separate application deployment process.

It runs directly on a Linux machine with the required commands and root privileges.

### AWS EC2 Environment

The script was developed and tested on:

- Cloud Provider: Amazon Web Services (AWS)
- Compute Service: Amazon EC2
- Operating System: Amazon Linux 2023
- Access Method: SSH
- Execution Environment: Bash shell

### Running on Another Linux Server

1. Connect to the Linux server using SSH.
2. Clone the GitHub repository.
3. Navigate to the project directory.
4. Make the script executable.
5. Execute the script using `sudo`.

Example:

```bash
ssh -i YOUR_KEY.pem ec2-user@YOUR_EC2_PUBLIC_IP

git clone https://github.com/aviii8767/bash-linux-user-creation.git

cd bash-linux-user-creation

chmod +x create-user.sh

sudo ./create-user.sh newuser "Linux Administrator"
```

Ensure that the required Linux utilities are installed and available on the target distribution.

## Challenges Faced and Solutions

### 1. Root Privilege Validation

**Challenge:** Linux account management commands require elevated privileges.

**Solution:** Added a root privilege check using the Bash `$UID` variable to prevent execution without root access.

### 2. Duplicate User Creation

**Challenge:** Attempting to create an account that already exists can result in command failure.

**Solution:** Used the `id` command to check whether the username already exists before creating the account.

### 3. Username Validation

**Challenge:** Usernames should follow the character restrictions defined by the script.

**Solution:** Implemented Bash regular-expression validation to allow lowercase letters, numbers, hyphens, and underscores.

### 4. Password Assignment on Amazon Linux

**Challenge:** The `passwd --stdin` approach was not suitable for the Amazon Linux environment used during development.

**Solution:** Used `chpasswd` to assign passwords through standard input.

### 5. Password Expiration Configuration

**Challenge:** The script needed to force a password change at the next applicable login.

**Solution:** Used `chage -d 0` to mark the password as expired.

### 6. Handling Partial Account Creation

**Challenge:** If password assignment fails after account creation, the system could be left with an incompletely configured account.

**Solution:** Implemented rollback using `userdel -r` when password assignment fails.

### 7. Handling Password Expiration Failure

**Challenge:** Password expiration configuration may fail even after the account and password have been created.

**Solution:** Added an interactive administrator choice to either continue without forced password change or remove the newly created account.

## What I Learned

Through this project, I practised:

- Writing and structuring Bash scripts.
- Working with command-line arguments and positional parameters.
- Validating user input using Bash conditional statements and regular expressions.
- Understanding Linux user and account management.
- Using Linux commands such as `useradd`, `chpasswd`, `chage`, and `userdel`.
- Handling command failures and exit statuses.
- Implementing rollback logic for partially completed operations.
- Working with Linux users and permissions on an AWS EC2 instance.
- Testing scripts in a real Linux server environment.

## Future Improvements

Potential improvements for future versions include:

- Implement cryptographically secure temporary password generation using OpenSSL or `/dev/urandom`.
- Add stronger password complexity requirements.
- Improve password and credential handling to avoid exposing temporary passwords in terminal output.
- Add username length and additional Linux username validation.
- Add structured logging for account creation operations.
- Add command-line options such as `--help`.
- Add support for optional group assignment.
- Improve rollback and cleanup handling.
- Add automated tests for different success and failure scenarios.

**Security note:** The current password generator uses `date +%s%N`, which is predictable and not cryptographically secure. The generated password is also displayed in plaintext. This implementation is intended for learning purposes and should not be used for creating sensitive production accounts.

## Contributing

Contributions, suggestions, and improvements are welcome.

To contribute:

1. Fork this repository.
2. Create a new feature branch.
3. Make your changes.
4. Test the script on a Linux environment.
5. Commit your changes with a meaningful commit message.
6. Open a pull request describing your changes.

Please ensure that changes do not introduce unsafe account-management behavior.

## Author

**Avishkar Gaware**

- GitHub: [Avishkar Gaware](https://github.com/aviii8767)
- Email: [gawareavishkar2004@gmail.com](mailto:gawareavishkar2004@gmail.com)

---

If you find this project useful for learning Bash scripting and Linux user administration, consider giving the repository a star.
