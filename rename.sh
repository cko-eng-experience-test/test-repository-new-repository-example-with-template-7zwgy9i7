#!/bin/bash

# Accept the new value as an argument
product=$1

# Loop through all files in the directory (excluding the .github directory)
for file in $(find . -type f ! -path "./.git/*" ! -name "*.sh"); do
  echo $file
  # Check if the file contains the string "template_product"
  if grep -q "template_product" "$file"; then
    # Replace all occurrences of "template_product" with the new value
    sed -i "s/template_product/$product/g" "$file"
  fi
done
