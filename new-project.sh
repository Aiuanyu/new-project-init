#!/bin/bash

# ------------------------------------------------------------------------------
# @description: Creates a new project directory, initializes a git repository,
#               and adds a .gitignore file.
# @author:      GHSRobert, Gemini CLI
# @version:     1.1
# @date:        20251117
#
# @history:
#   v1.1 (2025-11-17): Set default branch to 'main' using 'git init -b main'.
#   v1.0 (2025-11-17): Initial release.
# ------------------------------------------------------------------------------


# 腳本：建立一個新的 Git 專案資料夾
# 用法：./new-project.sh ProjectName

# 檢查是否提供了專案名稱
if [ -z "$1" ]; then
  echo "錯誤：請提供專案名稱。"
  echo "用法：./new-project.sh ProjectName"
  exit 1
fi

PROJECT_NAME=$1

# 檢查資料夾是否已經存在
if [ -d "$PROJECT_NAME" ]; then
  echo "錯誤：資料夾 '$PROJECT_NAME' 已經存在。"
  exit 1
fi

# 執行建立專案的步驟
echo "正在建立專案：$PROJECT_NAME..."

# 1. 建立新的資料夾
mkdir "$PROJECT_NAME"

# 進入該資料夾
cd "$PROJECT_NAME"

# 2. Git 初始化
git init -b main

# 3. 建立 .gitignore 檔案並加入規則
echo "/.vscode" > .gitignore

echo "專案 '$PROJECT_NAME' 已成功建立並完成 Git 初始化。"
echo "下一步："
echo "1. 在 GitHub Desktop 中，選擇 'File' > 'Add Existing Repository...'。"
echo "2. 選擇路徑：/Users/gjrobert/NAS/projects/$PROJECT_NAME"
