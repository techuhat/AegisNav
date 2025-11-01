# GitHub Pages Deployment Guide

## Quick Setup Steps

### 1. Initialize Git Repository (if not already done)
```bash
git init
git add .
git commit -m "Initial commit - AegisNav Dashboard"
```

### 2. Create GitHub Repository
1. Go to https://github.com/new
2. Repository name: `PixelVerse-Hackathon` (or any name you prefer)
3. Keep it public (required for free GitHub Pages)
4. Don't initialize with README (we already have one)
5. Click "Create repository"

### 3. Push to GitHub
```bash
git remote add origin https://github.com/YOUR_USERNAME/PixelVerse-Hackathon.git
git branch -M main
git push -u origin main
```

**Important:** Replace `YOUR_USERNAME` with your actual GitHub username!

### 4. Enable GitHub Pages
1. Go to your repository on GitHub
2. Click on "Settings" tab
3. Click on "Pages" in the left sidebar
4. Under "Build and deployment":
   - Source: Select "GitHub Actions"
5. That's it! The workflow will automatically trigger

### 5. Wait for Deployment
- Go to the "Actions" tab in your repository
- You'll see the "Deploy to GitHub Pages" workflow running
- Wait for it to complete (usually 2-3 minutes)
- Once done, your site will be live!

### 6. Access Your Website
Your website will be available at:
```
https://YOUR_USERNAME.github.io/PixelVerse-Hackathon/
```

## Making Updates

After making changes to your code:

```bash
git add .
git commit -m "Description of changes"
git push
```

The website will automatically rebuild and redeploy!

## Custom Domain (Optional)

If you have a custom domain:

1. Add a `CNAME` file in `web/` folder with your domain
2. Configure DNS settings with your domain provider
3. Update in GitHub Pages settings

## Troubleshooting

### Build fails?
- Check the Actions tab for error logs
- Make sure all dependencies are in `pubspec.yaml`
- Verify Flutter version compatibility

### Website not loading?
- Check if the base href is correct in the build command
- Clear browser cache
- Wait a few minutes after deployment

### 404 Error?
- Make sure repository name in workflow matches your actual repo name
- Check base-href parameter in the workflow file

## Build Locally

To test the web build locally before deploying:

```bash
flutter build web --release --base-href "/PixelVerse-Hackathon/"
cd build/web
python -m http.server 8000
```

Then visit: http://localhost:8000/PixelVerse-Hackathon/

## Important Notes

- The workflow file is at `.github/workflows/deploy.yml`
- Web build output is in `build/web` (don't commit this folder)
- Logo and assets are automatically included
- The app is responsive and works on all devices

---

Need help? Check GitHub Actions logs or Flutter documentation!
