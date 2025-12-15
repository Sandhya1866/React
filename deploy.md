# 🚀 Deployment Guide - Task Manager

## Quick Deployment Steps

### 1. GitHub Repository Setup
```bash
# Initialize git (if not done)
git init
git add .
git commit -m "Task Manager Full Stack Application"

# Create repository on GitHub, then:
git remote add origin https://github.com/YOUR_USERNAME/task-manager-fullstack.git
git push -u origin main
```

### 2. Backend Deployment (Railway - Free)

**Step 1:** Go to [Railway.app](https://railway.app)
**Step 2:** Sign up with GitHub
**Step 3:** New Project → Deploy from GitHub → Select your repo
**Step 4:** Choose "Backend" folder
**Step 5:** Add Environment Variables:
```
MONGO_URL=mongodb+srv://username:password@cluster.mongodb.net/taskmanager
JWT_SECRET=your-super-secret-jwt-key-12345
PORT=5000
NODE_ENV=production
```

**Your Backend URL:** `https://your-app-name.railway.app`

### 3. Database Setup (MongoDB Atlas - Free)

**Step 1:** Go to [MongoDB Atlas](https://www.mongodb.com/atlas)
**Step 2:** Create free cluster
**Step 3:** Create database user
**Step 4:** Get connection string
**Step 5:** Update Railway environment variables

### 4. Frontend Deployment (Vercel - Free)

**Step 1:** Go to [Vercel.com](https://vercel.com)
**Step 2:** Import GitHub repository
**Step 3:** Select "Frontend" folder
**Step 4:** Add Environment Variable:
```
REACT_APP_API_URL=https://your-backend-url.railway.app
```

**Your Frontend URL:** `https://your-app-name.vercel.app`

## Alternative Deployment Options

### Backend Alternatives:
- **Heroku** (Free tier discontinued)
- **Render** (Free tier available)
- **Cyclic** (Free tier)
- **Glitch** (Free tier)

### Frontend Alternatives:
- **Netlify** (Free tier)
- **GitHub Pages** (Free, but requires build setup)
- **Surge.sh** (Free tier)

## Environment Variables Reference

### Backend (.env):
```
MONGO_URL=mongodb+srv://username:password@cluster.mongodb.net/taskmanager
JWT_SECRET=your-super-secret-jwt-key
PORT=5000
NODE_ENV=production
```

### Frontend (Vercel):
```
REACT_APP_API_URL=https://your-backend-url.railway.app
```

## Post-Deployment Checklist

- [ ] Backend is accessible at your Railway URL
- [ ] Frontend is accessible at your Vercel URL
- [ ] User registration works
- [ ] User login works
- [ ] Task creation works
- [ ] Task editing/deletion works
- [ ] API endpoints respond correctly

## Live Demo URLs

After deployment, you'll have:
- **Frontend:** `https://task-manager-frontend.vercel.app`
- **Backend API:** `https://task-manager-backend.railway.app`
- **GitHub Repo:** `https://github.com/yourusername/task-manager-fullstack`

## Troubleshooting

### Common Issues:
1. **CORS Error:** Make sure backend CORS is configured for your frontend domain
2. **API Not Found:** Check REACT_APP_API_URL environment variable
3. **Database Connection:** Verify MongoDB Atlas connection string
4. **Build Fails:** Check all dependencies are in package.json

### Debug Steps:
1. Check deployment logs in Railway/Vercel
2. Test API endpoints directly
3. Check browser console for errors
4. Verify environment variables are set correctly