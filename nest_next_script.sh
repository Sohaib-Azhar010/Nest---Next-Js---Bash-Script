#!/bin/bash
# ------------------------------------------
# Full-Stack Project Creator: NestJS + Next.js
# No git initialization - ready for GitHub repo setup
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

echo "📁 Created project directory: $PROJECT_NAME"

# --- NestJS Backend ---
echo "🚀 Creating NestJS backend..."
npx @nestjs/cli new backend-nest --package-manager npm --skip-git

# Remove any .git directory that might have been created despite --skip-git
if [ -d "backend-nest/.git" ]; then
  rm -rf backend-nest/.git
  echo "🧹 Removed backend .git directory"
fi

# --- Next.js Frontend ---
echo "🌐 Creating Next.js frontend..."
npx create-next-app@latest frontend-next --yes --typescript --eslint --tailwind --app --src-dir --import-alias "@/*" --no-git

# Double-check and remove any .git directories
if [ -d "frontend-next/.git" ]; then
  rm -rf frontend-next/.git
  echo "🧹 Removed frontend .git directory"
fi

# Remove any .gitignore files to avoid conflicts with your main repo
if [ -f "backend-nest/.gitignore" ]; then
  rm backend-nest/.gitignore
  echo "🧹 Removed backend .gitignore"
fi

if [ -f "frontend-next/.gitignore" ]; then
  rm frontend-next/.gitignore
  echo "🧹 Removed frontend .gitignore"
fi

# Create a main .gitignore for the entire project
cat > .gitignore << 'EOF'
# Dependencies
node_modules/
*/node_modules/

# Build outputs
dist/
build/
.next/

# Environment variables
.env
.env.local
.env.development.local
.env.test.local
.env.production.local

# Logs
npm-debug.log*
yarn-debug.log*
yarn-error.log*
pnpm-debug.log*
lerna-debug.log*

# OS generated files
.DS_Store
.DS_Store?
._*
.Spotlight-V100
.Trashes
ehthumbs.db
Thumbs.db

# IDE files
.vscode/
.idea/
*.swp
*.swo

# Runtime data
pids
*.pid
*.seed
*.pid.lock

# Coverage directory used by tools like istanbul
coverage/

# nyc test coverage
.nyc_output

# Compiled binary addons
build/Release

# Optional npm cache directory
.npm

# Optional REPL history
.node_repl_history

# Output of 'npm pack'
*.tgz

# Yarn Integrity file
.yarn-integrity

# dotenv environment variables file
.env

# Next.js
.next/
out/

# NestJS
dist/

# Temporary folders
tmp/
temp/
EOF

# --- Done ---
echo ""
echo "✅ Project setup completed!"
echo ""
echo "Your structure:"
echo "$PROJECT_NAME/"
echo " ├── backend-nest/   (NestJS backend)"
echo " ├── frontend-next/  (Next.js frontend)"
echo " └── .gitignore      (Main project gitignore)"
