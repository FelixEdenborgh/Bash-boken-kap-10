
#!/bin/bash

# Display the script name
echo "Script name: $0"

# Display selected arguments
echo "First argument: ${1}"
echo "Third argument: ${3}"
echo "Tenth argument: ${10}"

# Display total number of arguments
echo "Total arguments: $#"

# Shift arguments if there are more than three
if [ "$#" -gt 3 ]; then
    shift 3
fi

# Display remaining arguments
echo "Remaining arguments:"

for arg in "$@"; do
    echo "$arg"
done

# Display number of remaining arguments
echo "Remaining argument count: $#"

