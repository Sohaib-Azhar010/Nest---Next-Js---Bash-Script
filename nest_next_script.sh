#!/bin/bash

# ------------------------------------------
# Full-Stack Project Creator: NestJS + Next.js
# Avoids nested git repositories
# ------------------------------------------

# Check if project name is given
if [ -z "$1" ]; then
  echo "❌ Please provide a project name."
  echo "Usage: $0 <project-name>"
  exit 1
fi

PROJECT_NAME=$1

# Move one directory up (so project isn't inside the script folder)
cd .. || exit

# Create project root directory
mkdir "$PROJECT_NAME"
cd "$PROJECT_NAME" || exit

# --- NestJS Backend ---
echo "🚀 Creating NestJS backend..."
npx @nestjs/cli new backend-nest --package-manager npm --skip-git

# --- Next.js Frontend ---
echo "🌐 Creating Next.js frontend..."
npx create-next-app@latest frontend-next --yes --typescript --eslint --tailwind --app --src-dir --import-alias "@/*" --no-git

# --- Done ---
echo "✅ Project setup completed!"
echo ""
echo "Your structure:"
echo "$PROJECT_NAME/"
echo " ├── backend-nest/   (NestJS backend)"
echo " └── frontend-next/  (Next.js frontend)"
