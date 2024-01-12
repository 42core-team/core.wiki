#!/bin/bash

# Change to the root directory of your GitHub Wiki
cd /path/to/your/wiki/root

# Start the sidebar file
echo "### Wiki Sidebar" > _Sidebar.md

# Function to create a markdown link from a file path
make_link() {
    local file=$1
    local name=$(basename "$file" .md)
    local path=$(dirname "$file" | sed 's|^\./||')
    
    # Check if the file is in the root directory or a subdirectory
    if [[ "$path" != "." ]]; then
        # File is in a subdirectory, exclude the directory from the link
        local link="[$name]($name)"
    else
        # File is in the root directory
        local link="[$name]($path/$name)"
    fi

    echo "$link"
}

# Find all markdown files and add them to the sidebar
find . -name '*.md' -not -name '_Sidebar.md' | sort | while read -r file; do
    # Calculate depth for indentation
    depth=$(grep -o "/" <<< "$file" | wc -l)
    indent=$(printf '  %.0s' $(seq 1 $depth))

    # Create a markdown list item
    echo "${indent}- $(make_link "$file")" >> _Sidebar.md
done

echo "Sidebar created."
