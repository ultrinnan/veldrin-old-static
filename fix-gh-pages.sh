#!/bin/bash

# Скрипт для виправлення HTML файлів для GitHub Pages
# Виправляє URL-кодування та інші проблеми

echo "Виправлення HTML файлів для GitHub Pages..."

# Знайти всі HTML файли та виправити URL-кодування
find . -name "*.html" -type f | while read file; do
    # Виправити %3F на ? в шляхах до JS/CSS файлів
    sed -i '' 's|%3F|?|g' "$file"
    
    # Виправити порожній base href на відносний
    sed -i '' 's|<base href="" />|<base href="./" />|g' "$file"
    
    echo "Виправлено: $file"
done

echo "Готово!"

