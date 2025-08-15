# Cursor to GitHub Deployment

This repository is set up with automated deployment from Cursor to GitHub using GitHub Actions.

## 🚀 Quick Deploy

### Option 1: Using PowerShell (Windows)
```powershell
.\deploy.ps1
```

### Option 2: Using Bash (Git Bash/WSL)
```bash
./deploy.sh
```

### Option 3: Manual Git Commands
```bash
git add .
git commit -m "Your commit message"
git push origin main
```

## 📋 Prerequisites

1. **Git Repository**: This project must be a git repository
2. **GitHub Remote**: Remote origin must point to your GitHub repository
3. **GitHub Actions**: Enabled in your repository settings

## 🔧 Setup Instructions

### 1. Initialize Git Repository (if not already done)
```bash
git init
git remote add origin https://github.com/heyitsmichellebee/repo16.08.2025.git
```

### 2. Enable GitHub Actions
- Go to your repository on GitHub
- Click on the "Actions" tab
- Click "Enable Actions" if prompted

### 3. Configure GitHub Pages (Optional)
- Go to repository Settings
- Scroll down to "Pages" section
- Select "Deploy from a branch"
- Choose "gh-pages" branch
- Click "Save"

## 📁 File Structure

```
├── .github/
│   └── workflows/
│       └── deploy.yml          # GitHub Actions workflow
├── deploy.sh                   # Bash deployment script
├── deploy.ps1                  # PowerShell deployment script
└── README.md                   # This file
```

## 🔄 How It Works

1. **Local Development**: Make changes in Cursor
2. **Run Deploy Script**: Execute `deploy.ps1` or `deploy.sh`
3. **Automatic Commit**: Script checks for uncommitted changes and commits them
4. **Push to GitHub**: Changes are pushed to your repository
5. **GitHub Actions**: Automatically triggers deployment workflow
6. **Deploy**: Builds and deploys your application

## 📊 Monitoring Deployments

- Check the **Actions** tab in your GitHub repository
- View deployment status and logs
- Monitor build and test results

## 🛠️ Customization

### Modify GitHub Actions Workflow
Edit `.github/workflows/deploy.yml` to:
- Change Node.js version
- Add custom build steps
- Modify deployment targets
- Add environment variables

### Modify Deployment Scripts
Edit `deploy.ps1` or `deploy.sh` to:
- Add custom validation
- Include additional git operations
- Modify commit message format

## 🚨 Troubleshooting

### Common Issues

1. **Permission Denied**: Make scripts executable
   ```bash
   chmod +x deploy.sh
   ```

2. **Git Not Found**: Ensure Git is installed and in PATH

3. **Authentication Failed**: Check GitHub credentials
   ```bash
   git config --global user.name "Your Name"
   git config --global user.email "your.email@example.com"
   ```

4. **Workflow Not Triggering**: Check branch names in workflow file

## 📞 Support

If you encounter issues:
1. Check GitHub Actions logs
2. Verify git configuration
3. Ensure repository permissions are correct

---

**Happy Deploying! 🎉** 