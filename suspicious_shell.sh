#! /bin/bash

PASSWD_FILE="/etc/passwd"

echo "Checking user shells for suspicious entries..."

# List of common shells for comparison
COMMON_SHELLS="/bin/bash /bin/sh /bin/dash /bin/zsh"

awk -F: '
{
    user=$1;
    shell=$7;
    if (shell !~ /^\/bin\/(bash|sh|dash|zsh)$/) {
        print "Suspicious or unusual shell for user: " user " -> " shell;
    }
}
' $PASSWD_FILE

echo "Check complete."


