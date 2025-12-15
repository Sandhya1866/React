# 🚀 GitHub Repository Setup & Deployment

## Step 1: Create GitHub Repository

1. Go to [GitHub.com](https://github.com)
2. Click "New Repository" (+ icon in top right)
3. Repository name: `task-manager-fullstack`
4. Description: `Full Stack Task Manager with React.js Frontend and Node.js Backend`
5. Make it **Public** (required for free deployments)
6. **DO NOT** initialize with README (we already have files)
7. Click "Create Repository"

## Step 2: Push Your Code

Copy and run these commands in your terminal:

```bash
# Add GitHub remote (replace YOUR_USERNAME with your GitHub username)
git remote add origin https://github.com/YOUR_USERNAME/task-manager-fullstack.git

# Push to GitHub
git branch -M main
git push -u origin main
```

## Step 3: Deploy Backend (Railway - Free)

1. Go to [Railway.app](https://railway.app)
2. Sign up with your GitHub account
3. Click "New Project"
4. Select "Deploy from GitHub repo"
5. Choose your `task-manager-fullstack` repository
6. Select "Backend" as the root directory
7. Add these environment variables in Railway:

```
MONGO_URL=mongodb+srv://username:password@cluster.mongodb.net/taskmanager
JWT_SECRET=your-super-secret-jwt-key-12345
PORT=5000
NODE_ENV=production
```

**Your Backend URL will be:** `https://your-app-name.railway.app`

## Step 4: Setup MongoDB Atlas (Free Database)

1. Go to [MongoDB Atlas](https://www.mongodb.com/atlas)
2. Sign up for free account
3. Create a new project
4. Build a cluster (choose FREE tier)
5. Create database user (username/password)
6. Add IP address (0.0.0.0/0 for all IPs)
7. Get connection string and update Railway environment

## Step 5: Deploy Frontend (Vercel - Free)

1. Go to [Vercel.com](https://vercel.com)
2. Sign up with your GitHub account
3. Click "New Project"
4. Import your GitHub repository
5. Set these build settings:
   - **Framework Preset:** Create React App
   - **Root Directory:** Frontend
   - **Build Command:** npm run build
   - **Output Directory:** build
6. Add environment variable:

```
REACT_APP_API_URL=https://your-backend-url.railway.app
```

**Your Frontend URL will be:** `https://your-app-name.vercel.app`

## Step 6: Update CORS (Important!)

After getting your Vercel URL, update the CORS configuration in `Backend/server.js`:

```javascript
app.use(cors({
  origin: [
    'http://localhost:3000',
    'https://your-actual-frontend-url.vercel.app'  // Replace with your actual URL
  ],
  credentials: true
}));
```

Then commit and push the changes:

```bash
git add .
git commit -m "Update CORS for production deployment"
git push origin main
```

## Your Live Application URLs

After deployment, you'll have:

- **🌐 Live Frontend:** `https://your-app-name.vercel.app`
- **🔗 Backend API:** `https://your-app-name.railway.app`
- **📁 GitHub Repo:** `https://github.com/yourusername/task-manager-fullstack`

## Testing Your Live App

1. Visit your Vercel URL
2. Register a new user account
3. Login with your credentials
4. Create, edit, and delete tasks
5. Test the profile page

## Troubleshooting

### Common Issues:
- **CORS Error:** Update the CORS origin with your actual Vercel URL
- **API Not Found:** Check the REACT_APP_API_URL environment variable
- **Database Connection:** Verify MongoDB Atlas connection string
- **Build Fails:** Check all dependencies are properly installed

### Debug Steps:
1. Check Railway logs for backend errors
2. Check Vercel function logs for frontend issues
3. Test API endpoints directly in browser
4. Check browser console for JavaScript errors

## Cost: 100% FREE! 🎉

- Railway: Free tier (500 hours/month)
- Vercel: Free tier (unlimited personal projects)
- MongoDB Atlas: Free tier (512MB storage)

Your application will be live and accessible worldwide at no cost!