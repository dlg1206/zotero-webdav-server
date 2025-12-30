#!/bin/bash

# Function to add a user
function add_user(){
  htdigest "/usr/local/apache/var/user.passwd" "zotero" "$1" || { echo "Failed to add user \"$1\""; exit 1; }
  echo "Added user \"$1\""
}

# Function to remove a user
function delete_user(){
  sed -i "/$1/d" "/usr/local/apache/var/user.passwd" || { echo "Failed to delete user \"$1\""; exit 1; }
  echo "Deleted user \"$1\""
}

# Main function to handle commands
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

# Run the main function with the arguments passed to the script
main "$1" "$2"
