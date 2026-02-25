#!/bin/bash

echo "=== Zeal Haven Vercel Deployment Guide ==="

echo ""
echo "Step 1: Create Vercel Account"
echo "Go to https://vercel.com/signup and create a free account"
echo "Use your email or GitHub/GitLab account to sign up"
echo ""

echo "Step 2: Install Vercel CLI"
echo "npm install -g vercel"
echo ""

echo "Step 3: Login to Vercel CLI"
echo "vercel login"
echo ""

echo "Step 4: Initialize Vercel Project"
echo "vercel --prod"
echo "This will:"
echo "  - Create a new project on Vercel"
echo "  - Connect to your Git repository"
echo "  - Deploy the frontend (React) part"
echo ""

echo "Step 5: Configure Environment Variables"
echo "Vercel will automatically detect and deploy the frontend"
echo "The backend (Node.js) will need to be handled separately"
echo ""

echo "Step 6: Access Your Deployment"
echo "After deployment, you'll get a URL like zeal-haven.vercel.app"
echo ""

echo "=== Important Notes ==="
echo "- Vercel deploys the frontend (React) by default"
echo "- The backend (Node.js) needs separate deployment"
echo "- You can use Vercel Functions for API endpoints"
echo ""

echo "Would you like me to proceed with the deployment? (y/n)"