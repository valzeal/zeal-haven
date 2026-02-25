#!/bin/bash

echo "=== Zeal Haven Netlify Deployment Guide ==="

echo ""
echo "Step 1: Create Netlify Account"
echo "Go to https://netlify.com/signup"
echo "Sign up with email or GitHub (no phone verification needed)"
echo ""

echo "Step 2: Install Netlify CLI"
echo "npm install -g netlify-cli"
echo ""

echo "Step 3: Login to Netlify"
echo "netlify login"
echo "This will open a browser for authentication"
echo ""

echo "Step 4: Initialize Netlify Project"
echo "netlify init"
echo "Follow the prompts to create a new site"
echo ""

echo "Step 5: Deploy to Netlify"
echo "netlify deploy --prod"
echo "This will deploy the frontend (React) to Netlify"
echo ""

echo "Step 6: Access Your Site"
echo "After deployment, you'll get a URL like zeal-haven.netlify.app"
echo ""

echo "=== Important Notes ==="
echo "- Netlify deploys the React frontend by default"
echo "- The backend (Node.js) needs separate deployment"
echo "- HTTPS is automatically configured"
echo "- Free hosting with global CDN"
echo ""

echo "Would you like me to proceed with the deployment? (y/n)"