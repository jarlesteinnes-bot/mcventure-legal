# MCVenture Legal Documents

This repository hosts the legal documents for the MCVenture iOS app.

## 📄 Documents

- **Privacy Policy** - `privacy-policy.html`
- **Terms of Service** - `terms-of-service.html`  
- **Home Page** - `index.html`

## 🌐 Live URLs (After GitHub Pages Setup)

Once you push this to GitHub and enable GitHub Pages, your URLs will be:

```
https://YOUR_GITHUB_USERNAME.github.io/mcventure-legal/
https://YOUR_GITHUB_USERNAME.github.io/mcventure-legal/privacy-policy.html
https://YOUR_GITHUB_USERNAME.github.io/mcventure-legal/terms-of-service.html
```

## 🚀 Setup Instructions

### Step 1: Create GitHub Repository

1. Go to https://github.com/new
2. Repository name: `mcventure-legal`
3. Description: "Legal documents for MCVenture iOS app"
4. Set to **Public** (required for free GitHub Pages)
5. Click "Create repository"

### Step 2: Push Your Files

Run these commands in Terminal:

```bash
cd ~/Desktop/MCVenture_Legal

# Add all files
git add .
git commit -m "Initial commit: Privacy Policy and Terms of Service"

# Connect to GitHub (replace YOUR_USERNAME with your GitHub username)
git remote add origin https://github.com/YOUR_USERNAME/mcventure-legal.git

# Push to GitHub
git branch -M main
git push -u origin main
```

### Step 3: Enable GitHub Pages

1. Go to your repository on GitHub
2. Click **Settings** → **Pages** (in left sidebar)
3. Under "Source":
   - Branch: **main**
   - Folder: **/ (root)**
4. Click **Save**
5. Wait 1-2 minutes for deployment

### Step 4: Get Your URLs

Your pages will be live at:
- **Home**: `https://YOUR_USERNAME.github.io/mcventure-legal/`
- **Privacy**: `https://YOUR_USERNAME.github.io/mcventure-legal/privacy-policy.html`
- **Terms**: `https://YOUR_USERNAME.github.io/mcventure-legal/terms-of-service.html`

## 📱 For App Store Connect

Use these URLs in App Store Connect:

1. **Privacy Policy URL**: 
   ```
   https://YOUR_USERNAME.github.io/mcventure-legal/privacy-policy.html
   ```

2. **Terms of Service URL** (optional):
   ```
   https://YOUR_USERNAME.github.io/mcventure-legal/terms-of-service.html
   ```

3. **Support URL**: 
   ```
   https://YOUR_USERNAME.github.io/mcventure-legal/
   ```

## ✅ Verification

After setup, verify your pages work:
1. Visit the URLs in your browser
2. Check that pages load correctly
3. Verify mobile responsiveness
4. Test all internal links

## 📝 Updating Documents

To update any document:

```bash
cd ~/Desktop/MCVenture_Legal

# Edit the HTML files as needed
# Then commit and push:

git add .
git commit -m "Update privacy policy"
git push
```

Changes will be live within 1-2 minutes.

## 🎨 Design

All pages feature:
- MCVenture gradient branding (orange → red)
- Mobile-responsive design
- Clean, professional layout
- Apple Human Interface Guidelines compliance

## ⚙️ Alternative: Use Your Own Domain (Optional)

If you have a custom domain:

1. Add a file named `CNAME` with your domain:
   ```
   mcventure.app
   ```

2. Configure DNS with your domain provider:
   - Add A records pointing to GitHub Pages IPs
   - Or add CNAME record to `YOUR_USERNAME.github.io`

3. Enable HTTPS in GitHub Pages settings

Then your URLs become:
- `https://mcventure.app/privacy-policy.html`
- `https://mcventure.app/terms-of-service.html`

## 📞 Support

For questions about these documents:
- Email: privacy@mcventure.app
- GitHub Issues: Create an issue in this repository

---

**Last Updated:** November 24, 2025
