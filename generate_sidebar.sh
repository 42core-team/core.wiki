#!/bin/bash

# Change to the root directory of your GitHub Wiki
cd /path/to/your/wiki/root

# Start the sidebar file
echo "### Wiki Sidebar" > _Sidebar.md

# Function to create a markdown link from a file path
make_link() {
    local file=$1
    local name=$(basename "$file" .md)
    echo "[$name]($name)"
}

# Process each folder and file
process_directory() {
    local path=$1
    local indent=$2

    # List directories first
    for dir in $(find "$path" -maxdepth 1 -type d | sort); do
        if [ "$dir" != "$path" ]; then
            local dirname=$(basename "$dir")
            # Add the directory name as a section header
            echo "${indent}- ${dirname}:" >> _Sidebar.md
            # Process the directory recursively
            process_directory "$dir" "$indent    "
        fi
    done

    # Then list files
    for file in $(find "$path" -maxdepth 1 -type f -name '*.md' -not -name '_Sidebar.md' | sort); do
        # Create a markdown list item
        echo "${indent}  - $(make_link "$file")" >> _Sidebar.md
    done
}

# Start processing from the root directory
process_directory "." ""

echo "Sidebar created."
