#!/bin/bash

# FOLICEA Summit 2025 - Deployment Script
echo "🚀 Starting FOLICEA Summit 2025 deployment..."

# Check if git is initialized
if [ ! -d ".git" ]; then
    echo "📁 Initializing git repository..."
    git init
    git add .
    git commit -m "Initial commit - FOLICEA Summit 2025"
    git branch -M main
    echo "✅ Git repository initialized"
else
    echo "📁 Git repository already exists"
fi

# Check if remote origin exists
if ! git remote get-url origin > /dev/null 2>&1; then
    echo "🔗 Please add your GitHub repository as remote origin:"
    echo "   git remote add origin https://github.com/YOUR_USERNAME/folicea-summit-2025.git"
    echo "   git push -u origin main"
else
    echo "🔄 Pushing to GitHub..."
    git add .
    git commit -m "Update: Prepare for Netlify deployment"
    git push origin main
    echo "✅ Code pushed to GitHub"
fi

# Build the project
echo "🔨 Building the project..."
npm run build
echo "✅ Build completed"

echo ""
echo "🎉 Deployment preparation completed!"
echo ""
echo "📋 Next steps:"
echo "1. Go to https://app.netlify.com/teams/wesley-24/projects"
echo "2. Click 'Add new site' → 'Import an existing project'"
echo "3. Connect your GitHub account"
echo "4. Select your folicea-summit-2025 repository"
echo "5. Click 'Deploy site'"
echo ""
echo "🔗 Your site will be live at: https://your-site-name.netlify.app"
echo ""
echo "📚 For detailed instructions, see: NETLIFY_DEPLOYMENT.md"
