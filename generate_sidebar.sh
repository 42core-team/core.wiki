#!/bin/bash

# Change to the root directory of your GitHub Wiki
cd /path/to/your/wiki/root

# Start the sidebar HTML file
echo "<div id='wiki-sidebar'>" > _Sidebar.html
echo "<h3>Wiki Sidebar</h3>" >> _Sidebar.html

# Function to create an HTML link from a file path
make_link() {
    local file=$1
    local name=$(basename "$file" .md)
    echo "<li><a href='$name'>$name</a></li>"
}

# Process each folder and file
process_directory() {
    local path=$1
    local depth=$2

    echo "<ul>" >> _Sidebar.html

    # List files in the directory first
    for file in $(find "$path" -maxdepth 1 -type f -name '*.md' -not -name '_Sidebar.md' | sort); do
        # Create an HTML list item
        echo "$(make_link "$file")" >> _Sidebar.html
    done

    # Then list directories
    for dir in $(find "$path" -maxdepth 1 -type d | sort); do
        if [ "$dir" != "$path" ]; then
            local dirname=$(basename "$dir")
            # Add the directory name as a section header
            echo "<li><strong>$dirname</strong>" >> _Sidebar.html
            # Process the directory recursively
            process_directory "$dir" $((depth+1))
            echo "</li>" >> _Sidebar.html
        fi
    done

    echo "</ul>" >> _Sidebar.html
}

# Start processing from the root directory
process_directory "." 0

echo "</div>" >> _Sidebar.html

echo "HTML Sidebar created."
