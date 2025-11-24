#!/bin/bash

# MCVenture Legal Documents - GitHub Pages Setup Script
# This script automates the GitHub repository creation and deployment

set -e  # Exit on any error

echo "======================================================================"
echo "MCVenture Legal Documents - GitHub Pages Setup"
echo "======================================================================"
echo ""

# Colors for output
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# Check if GitHub CLI is installed
if ! command -v gh &> /dev/null; then
    echo -e "${YELLOW}GitHub CLI not found. Installing...${NC}"
    echo ""
    echo "Would you like to install GitHub CLI? (y/n)"
    read -r response
    if [[ "$response" =~ ^([yY][eE][sS]|[yY])$ ]]; then
        brew install gh
        echo -e "${GREEN}✓ GitHub CLI installed${NC}"
    else
        echo -e "${RED}GitHub CLI is required. Please install manually:${NC}"
        echo "  brew install gh"
        echo ""
        echo "Or use manual setup instead (see SETUP_GUIDE.md)"
        exit 1
    fi
fi

echo -e "${BLUE}Step 1: GitHub Authentication${NC}"
echo "--------------------------------------------------------------------"

# Check if already authenticated
if gh auth status &> /dev/null; then
    echo -e "${GREEN}✓ Already authenticated with GitHub${NC}"
else
    echo "Please authenticate with GitHub..."
    gh auth login
fi

echo ""
echo -e "${BLUE}Step 2: Repository Information${NC}"
echo "--------------------------------------------------------------------"

# Get GitHub username
GH_USERNAME=$(gh api user --jq '.login')
echo -e "${GREEN}✓ GitHub Username: ${GH_USERNAME}${NC}"

REPO_NAME="mcventure-legal"
REPO_DESCRIPTION="Legal documents for MCVenture iOS app"

echo ""
echo -e "${BLUE}Step 3: Creating GitHub Repository${NC}"
echo "--------------------------------------------------------------------"

# Check if repo already exists
if gh repo view "${GH_USERNAME}/${REPO_NAME}" &> /dev/null; then
    echo -e "${YELLOW}Repository ${REPO_NAME} already exists${NC}"
    echo "Do you want to use the existing repository? (y/n)"
    read -r response
    if [[ ! "$response" =~ ^([yY][eE][sS]|[yY])$ ]]; then
        echo -e "${RED}Setup cancelled${NC}"
        exit 1
    fi
else
    echo "Creating repository: ${REPO_NAME}"
    gh repo create "${REPO_NAME}" \
        --public \
        --description "${REPO_DESCRIPTION}" \
        --source=. \
        --remote=origin \
        --push
    
    echo -e "${GREEN}✓ Repository created and files pushed${NC}"
fi

echo ""
echo -e "${BLUE}Step 4: Enabling GitHub Pages${NC}"
echo "--------------------------------------------------------------------"

# Enable GitHub Pages
echo "Enabling GitHub Pages..."
gh api -X POST "repos/${GH_USERNAME}/${REPO_NAME}/pages" \
    -f source[branch]=main \
    -f source[path]="/" \
    2>/dev/null || echo "GitHub Pages may already be enabled"

echo -e "${GREEN}✓ GitHub Pages enabled${NC}"

echo ""
echo -e "${BLUE}Step 5: Waiting for deployment${NC}"
echo "--------------------------------------------------------------------"
echo "Waiting for GitHub Pages to deploy (this takes 1-2 minutes)..."
sleep 30
echo -e "${GREEN}✓ Deployment in progress...${NC}"

echo ""
echo "======================================================================"
echo -e "${GREEN}✅ SETUP COMPLETE!${NC}"
echo "======================================================================"
echo ""
echo -e "${BLUE}Your live URLs:${NC}"
echo ""
echo -e "${GREEN}Privacy Policy URL (for App Store Connect):${NC}"
echo "https://${GH_USERNAME}.github.io/${REPO_NAME}/privacy-policy.html"
echo ""
echo -e "${GREEN}Support URL (for App Store Connect):${NC}"
echo "https://${GH_USERNAME}.github.io/${REPO_NAME}/"
echo ""
echo -e "${GREEN}Terms of Service URL:${NC}"
echo "https://${GH_USERNAME}.github.io/${REPO_NAME}/terms-of-service.html"
echo ""
echo "======================================================================"
echo ""
echo -e "${YELLOW}Note:${NC} It may take 1-2 more minutes for pages to be fully accessible."
echo "      If you get a 404 error, wait a moment and refresh."
echo ""
echo -e "${BLUE}Next step:${NC} Copy the Privacy Policy URL to App Store Connect!"
echo ""

# Save URLs to file
cat > URLS.txt << EOF
MCVenture Legal Documents - Live URLs
=====================================

Privacy Policy (REQUIRED for App Store):
https://${GH_USERNAME}.github.io/${REPO_NAME}/privacy-policy.html

Support URL (REQUIRED for App Store):
https://${GH_USERNAME}.github.io/${REPO_NAME}/

Terms of Service (optional):
https://${GH_USERNAME}.github.io/${REPO_NAME}/terms-of-service.html

Repository:
https://github.com/${GH_USERNAME}/${REPO_NAME}

Created: $(date)
EOF

echo -e "${GREEN}✓ URLs saved to URLS.txt${NC}"
echo ""
echo "Opening your Privacy Policy in browser..."
sleep 5
open "https://${GH_USERNAME}.github.io/${REPO_NAME}/privacy-policy.html"

echo ""
echo "🎉 Done! Your legal documents are live!"
