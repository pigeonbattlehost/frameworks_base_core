#!/bin/bash

echo "--- ZenithOS Git Commiter ---"
echo "You're in: $(pwd)"
read -p "Begin adding git in this directory? (Y/n): " confirm

if [[ $confirm == [yY] || $confirm == "y" ]]; then
    # Инициализация, если еще нет
    if [ ! -d ".git" ]; then
        git init
        echo "[+] Git initialized."
    fi

    # Проверяем, есть ли уже remote origin
    if ! git remote get-url origin &> /dev/null; then
        echo "[!] Remote 'origin' not found."
        read -p "Enter GitHub repository URL (https://github.com/...): " repo_url
        git remote add origin "$repo_url"
        echo "[+] Remote added."
    fi

    # Имя коммита и описание
    read -p "Name of the commit?: " commit_name
    read -p "Description (optional, leave blank for no desc.): " commit_desc

    # Добавляем файлы
    git add .

    # Делаем коммит
    if [ -z "$commit_desc" ]; then
        git commit -m "$commit_name"
    else
        git commit -m "$commit_name" -m "$commit_desc"
    fi

    # Фиксим ветку под main
    git branch -M main

    echo "[+] Branch set to 'main' and commit created."
    echo "--- Now pushing to GitHub ---"

    # Пушим
    git push -u origin main

    echo "[!] All done, bro! ZenithOS is updated."
else
    echo "[!] Aborted. Stay safe!"
fi

