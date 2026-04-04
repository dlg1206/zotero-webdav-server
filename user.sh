#!/bin/bash

PASSWD_FILE="/usr/local/apache/var/user.passwd"

# Function to add a user
function add_user(){
  htpasswd "$PASSWD_FILE" "$1" || { echo "Failed to add user \"$1\""; exit 1; }
  echo "Added user \"$1\""
}

# Function to remove a user
function delete_user(){
  htpasswd -D "$PASSWD_FILE" "$1" || { echo "Failed to delete user \"$1\""; exit 1; }
  echo "Deleted user \"$1\""
}

# Main function
function main(){
  if [ -z "$1" ] || [ -z "$2" ]; then
    echo "Usage: $0 {add|del} <username>"
    exit 1
  fi

  case "$1" in
    add)
      add_user "$2"
      ;;
    del)
      delete_user "$2"
      ;;
    *)
      echo "Invalid option. Use 'add' or 'del'."
      exit 1
      ;;
  esac
}

main "$1" "$2"
