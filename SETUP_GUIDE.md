# Quick Setup Guide for App Store Connect

## ✅ What's Been Created

Your legal documents are ready in: `~/Desktop/MCVenture_Legal/`

**Files:**
- `index.html` - Landing page
- `privacy-policy.html` - Full privacy policy (GDPR & CCPA compliant)
- `terms-of-service.html` - Terms of service
- `README.md` - Detailed setup instructions

---

## 🚀 Quick Setup (5 Minutes)

### Option A: GitHub Pages (FREE & RECOMMENDED)

**Step 1: Create GitHub Account** (if you don't have one)
- Go to https://github.com/signup
- Create free account

**Step 2: Create Repository**
1. Go to https://github.com/new
2. Repository name: `mcventure-legal`
3. Description: "Legal documents for MCVenture"
4. **IMPORTANT**: Set to **Public** (required for free GitHub Pages)
5. Click "Create repository"

**Step 3: Push Files**

Open Terminal and run:

```bash
cd ~/Desktop/MCVenture_Legal

# If you haven't set up git, run these first:
git config --global user.name "Your Name"
git config --global user.email "your@email.com"

# Add and commit files
git add .
git commit -m "Initial commit: Legal documents"

# Connect to GitHub (REPLACE 'YOUR_USERNAME' with your actual GitHub username)
git remote add origin https://github.com/YOUR_USERNAME/mcventure-legal.git
git branch -M main
git push -u origin main
```

**Step 4: Enable GitHub Pages**
1. Go to your repo: `https://github.com/YOUR_USERNAME/mcventure-legal`
2. Click **Settings** (top right)
3. Click **Pages** (left sidebar)
4. Under "Branch": Select **main** → **/ (root)** → **Save**
5. Wait 1-2 minutes

**Step 5: Get Your URLs**

Your live URLs will be:
```
Privacy Policy:
https://YOUR_USERNAME.github.io/mcventure-legal/privacy-policy.html

Terms of Service:
https://YOUR_USERNAME.github.io/mcventure-legal/terms-of-service.html

Support URL:
https://YOUR_USERNAME.github.io/mcventure-legal/
```

---

### Option B: Alternative Free Hosting

If you don't want to use GitHub:

**1. Netlify (netlify.com)**
- Drag & drop the `MCVenture_Legal` folder
- Get instant URLs
- Free forever

**2. Vercel (vercel.com)**
- Import from GitHub
- Automatic deployments
- Free forever

**3. GitHub Gist (gist.github.com)**
- Create new gist
- Paste HTML content
- Get public URL

---

## 📱 For App Store Connect

Once your pages are live, enter these URLs:

### Privacy Policy URL (REQUIRED)
```
https://YOUR_USERNAME.github.io/mcventure-legal/privacy-policy.html
```

### Support URL (REQUIRED)
```
https://YOUR_USERNAME.github.io/mcventure-legal/
```

### Terms of Service URL (optional)
```
https://YOUR_USERNAME.github.io/mcventure-legal/terms-of-service.html
```

---

## ✅ Verification Checklist

Before submitting to App Store:

- [ ] Pages are publicly accessible
- [ ] Privacy policy loads correctly
- [ ] All links work
- [ ] Pages work on mobile
- [ ] HTTPS is enabled (GitHub Pages does this automatically)
- [ ] URLs copied to App Store Connect

---

## 🔧 Troubleshooting

### Issue: Git push asks for password
**Solution:** Use a Personal Access Token instead
1. GitHub → Settings → Developer settings → Personal access tokens
2. Generate new token (classic)
3. Select "repo" scope
4. Use token as password when pushing

### Issue: Pages not loading
**Solution:**
- Wait 2-3 minutes after enabling GitHub Pages
- Check repository is Public, not Private
- Verify files are in root directory (not in a subfolder)

### Issue: 404 Error
**Solution:**
- Make sure filenames are exact: `privacy-policy.html` (not `Privacy Policy.html`)
- Check GitHub Pages is enabled in Settings
- Verify branch is set to `main`

---

## 📝 What's in the Documents

### Privacy Policy
- ✅ GDPR compliant
- ✅ CCPA compliant  
- ✅ Explains GPS, motion, photo permissions
- ✅ Covers iCloud & CloudKit usage
- ✅ No data selling statement
- ✅ User rights (access, deletion, export)
- ✅ Children's privacy (COPPA)
- ✅ Contact information

### Terms of Service
- ✅ User responsibilities
- ✅ Safety disclaimers
- ✅ Limitation of liability
- ✅ Intellectual property
- ✅ Termination policy
- ✅ Governing law

---

## 🎨 Design Features

All pages include:
- ✅ MCVenture branding (orange → red gradient)
- ✅ Mobile-responsive design
- ✅ Professional typography
- ✅ Easy-to-read layout
- ✅ Internal navigation links
- ✅ Contact information

---

## 📞 Need Help?

If you get stuck:

1. **Check README.md** - Detailed instructions with screenshots
2. **GitHub Docs** - https://docs.github.com/en/pages
3. **Test locally** - Open `index.html` in your browser to preview

---

## ⏱️ Time Estimate

- GitHub account creation: 2 minutes
- Repository setup: 1 minute
- Push files: 1 minute
- Enable Pages: 30 seconds
- Verification: 2 minutes

**Total: ~5-7 minutes**

---

## 🎯 Quick Commands

Copy these commands (replace YOUR_USERNAME):

```bash
# Navigate to folder
cd ~/Desktop/MCVenture_Legal

# Set up git (first time only)
git config --global user.name "Your Name"
git config --global user.email "your@email.com"

# Commit files
git add .
git commit -m "Legal documents for MCVenture"

# Push to GitHub
git remote add origin https://github.com/YOUR_USERNAME/mcventure-legal.git
git branch -M main
git push -u origin main
```

Then enable GitHub Pages in repository Settings → Pages.

---

**Your URLs:** `https://YOUR_USERNAME.github.io/mcventure-legal/privacy-policy.html`

**Ready for App Store Connect!** ✅
