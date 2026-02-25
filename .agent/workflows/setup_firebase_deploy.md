---
description: Configures credentials and the project to enable Continuous Deployment (CD) to Firebase.
---

# Configuration Guide: Continuous Deployment to Firebase

Your repository already has the pipeline configured (`.github/workflows/main_pipeline.yml`), but **GitHub needs permission** to talk to Firebase.

Follow these one-time steps to connect the dots.

## 1. Create Project in Firebase Console
1. Go to [console.firebase.google.com](https://console.firebase.google.com/).
2. Create a new project (or use an existing one).
3. **Important**: Copy the `Project ID` (e.g.: `progrese-app-v1`).

## 2. Configure the Pipeline
1. Open the `.github/workflows/main_pipeline.yml` file in this repo.
2. Look for the line `projectId: progrese-prod` (at the end of the file).
3. Change `progrese-prod` to your actual `Project ID`.

## 3. Obtain Credentials (Service Account)
We need a key so that GitHub Actions can deploy without you logging in.

1. Install Firebase CLI (if you don't have it):
   ```bash
   npm install -g firebase-tools
   ```
2. Log in:
   ```bash
   firebase login
   ```
3. **Generate the token for GitHub**:
   This command will automatically set up the secret in your repository if you have admin permissions:
   ```bash
   firebase init hosting:github
   ```
   *   Follow the instructions.
   *   When it asks "For which GitHub repository would you like to set up a GitHub workflow?", type: `user/repo` (your user and repo name).
   *   This will create the `FIREBASE_SERVICE_ACCOUNT` secret automatically on GitHub.

   **Manual Alternative (if the command fails)**:
   1. Go to your project settings in Firebase Console > Service Accounts.
   2. Generate a new private key (download the JSON).
   3. Go to your Repo on GitHub > Settings > Secrets and variables > Actions.
   4. Create a **New Repository Secret**:
      - Name: `FIREBASE_SERVICE_ACCOUNT`
      - Value: (Paste the entire content of the downloaded JSON).

## 4. Test
Push to the `main` branch.
- If everything is correct, you will see in the "Actions" tab of GitHub that the `Deploy to Firebase Hosting` job runs and your website will be online in minutes.
