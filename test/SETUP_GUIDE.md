# GitHub Repository Setup Guide

This guide will help you initialize and push this project to GitHub.

## Prerequisites

- Git installed on your system
- GitHub account created
- GitHub CLI (gh) installed (optional but recommended)

## Option 1: Using GitHub CLI (Recommended)

```bash
# 1. Navigate to project directory
cd /workspaces/test

# 2. Initialize git repository (if not already done)
git init

# 3. Add all files
git add .

# 4. Create initial commit
git commit -m "Initial commit: DevOps Intern Final Assessment"

# 5. Create GitHub repository and push (GitHub CLI will handle everything)
gh repo create devops-intern-final --public --source=. --remote=origin --push
```

## Option 2: Using Git Commands

### Step 1: Create Repository on GitHub

1. Go to https://github.com
2. Click the "+" icon in the top right
3. Select "New repository"
4. Name: `devops-intern-final`
5. Description: "Complete DevOps workflow demonstrating Git, Linux, Docker, CI/CD, Nomad, and monitoring"
6. Visibility: **Public**
7. Do NOT initialize with README, .gitignore, or license (we already have them)
8. Click "Create repository"

### Step 2: Push Local Repository

```bash
# 1. Navigate to project directory
cd /workspaces/test

# 2. Initialize git repository (if not already done)
git init

# 3. Add all files
git add .

# 4. Create initial commit
git commit -m "Initial commit: DevOps Intern Final Assessment"

# 5. Add remote repository (replace YOUR_USERNAME with your GitHub username)
git remote add origin https://github.com/YOUR_USERNAME/devops-intern-final.git

# 6. Rename branch to main (if needed)
git branch -M main

# 7. Push to GitHub
git push -u origin main
```

## Step 3: Update README.md

After pushing, update the README.md with your actual information:

1. Replace `YOUR_USERNAME` with your GitHub username in:
   - CI badge URL
   - Author section
   - Clone command

2. Replace `DevOps Student` with your actual name

3. Add your email address in the Author section

4. Commit and push the changes:
```bash
git add README.md
git commit -m "Update README with personal information"
git push
```

## Step 4: Verify GitHub Actions

1. Go to your repository on GitHub
2. Click the "Actions" tab
3. You should see the CI workflow running
4. Wait for it to complete (should show green checkmark)
5. Copy the badge markdown from the Actions page
6. Ensure it's correctly added to your README.md

## Step 5: Verify All Files

Check that all required files are in your repository:

```bash
git ls-files
```

Expected output should include:
- README.md
- hello.py
- Dockerfile
- .gitignore
- .github/workflows/ci.yml
- scripts/sysinfo.sh
- nomad/hello.nomad
- monitoring/loki_setup.txt
- test_all.sh
- SETUP_GUIDE.md (this file)

## Troubleshooting

### Authentication Issues

If you encounter authentication issues:

**Using Personal Access Token:**
```bash
# Generate token at: https://github.com/settings/tokens
# Select scopes: repo, workflow
# Use token as password when prompted
```

**Using SSH:**
```bash
# Generate SSH key
ssh-keygen -t ed25519 -C "your.email@example.com"

# Add to SSH agent
eval "$(ssh-agent -s)"
ssh-add ~/.ssh/id_ed25519

# Add public key to GitHub: https://github.com/settings/keys
cat ~/.ssh/id_ed25519.pub

# Change remote to SSH
git remote set-url origin git@github.com:YOUR_USERNAME/devops-intern-final.git
```

### Branch Name Issues

If your default branch is not "main":
```bash
git branch -M main
git push -u origin main
```

### .gitignore Not Working

If files are already tracked:
```bash
git rm -r --cached .
git add .
git commit -m "Fix gitignore"
git push
```

## Making Future Changes

```bash
# 1. Make your changes to files

# 2. Check status
git status

# 3. Stage changes
git add .

# 4. Commit with descriptive message
git commit -m "Description of changes"

# 5. Push to GitHub
git push
```

## Best Practices

1. **Commit Often**: Make small, logical commits
2. **Write Clear Messages**: Describe what and why, not how
3. **Test Before Pushing**: Run `./test_all.sh` before each push
4. **Review Changes**: Use `git diff` to review before committing
5. **Keep README Updated**: Update documentation as you make changes

## Submission Checklist

Before submitting, verify:

- [ ] All files are committed and pushed
- [ ] README.md has your name and current date
- [ ] CI/CD pipeline is green (passing)
- [ ] All scripts are executable and tested
- [ ] Docker image builds successfully
- [ ] Repository is public
- [ ] No sensitive information (passwords, keys) in commits
- [ ] Documentation is clear and complete

## Getting the Repository URL

After creating the repository, you can get the URL:

```bash
# If using GitHub CLI
gh repo view --web

# Or construct manually
echo "https://github.com/YOUR_USERNAME/devops-intern-final"
```

## Final Verification

Run the complete test suite one more time:

```bash
./test_all.sh
```

If all tests pass, your project is ready for submission! 🎉

## Need Help?

- GitHub Documentation: https://docs.github.com
- Git Documentation: https://git-scm.com/doc
- GitHub Actions: https://docs.github.com/en/actions
- Stack Overflow: https://stackoverflow.com/questions/tagged/git

---

Good luck with your DevOps journey! 🚀
