#!/bin/bash

# Check if project name is given
if [ -z "$1" ]; then
  echo "❌ Please provide a project name."
  echo "Usage: $0 <project-name>"
  exit 1
fi

PROJECT_NAME=$1

# Create project root directory
mkdir "$PROJECT_NAME"
cd "$PROJECT_NAME" || exit

echo "🚀 Creating NestJS backend..."
npx @nestjs/cli new backend-nest -y

echo "🌐 Creating Next.js frontend..."
npx create-next-app@latest frontend-next --typescript --eslint --tailwind --app --src-dir --import-alias "@/*"

echo "✅ Project setup completed!"
echo "Your structure:"
echo "$PROJECT_NAME/"
echo " ├── backend-nest/   (NestJS backend)"
echo " └── frontend-nest/  (Next.js frontend)"
