
#!/bin/bash

# Simple text-based web browser

PAGE_FILE="/tmp/browser-page.html"

# Store browsing history
history=()
current=-1

# Check if required programs are installed
if ! command -v wget >/dev/null || ! command -v links >/dev/null; then
    echo "Error: wget and links must be installed."
    exit 1
fi

# Display the web page
show_page() {
    echo "Loading $1..."

    if wget -q -O "$PAGE_FILE" "$1"; then
        links -dump "$PAGE_FILE"
    else
        echo "Could not load the web page."
        return 1
    fi
}

while true; do

    echo
    echo "Simple Web Browser"
    echo "Enter a URL to visit"
    echo "b. Back"
    echo "q. Quit"

    read -p "Your choice: " choice

    case "$choice" in
        q)
            echo "Closing browser..."
            break
            ;;

        b)
            if [ "$current" -gt 0 ]; then
                current=$((current - 1))
                show_page "${history[$current]}"
            else
                echo "No previous page available."
            fi
            ;;

        *)
            if show_page "$choice"; then

                # Remove forward history
                history=("${history[@]:0:$((current + 1))}")

                # Add new URL to history
                history+=("$choice")

                # Keep only the last 10 URLs
                if [ "${#history[@]}" -gt 10 ]; then
                    history=("${history[@]:1}")
                fi

                current=$((${#history[@]} - 1))
            fi
            ;;
    esac

done

rm -f "$PAGE_FILE"
echo "Browser finished."

