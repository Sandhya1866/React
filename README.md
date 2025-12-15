# Task Manager - Full Stack Web Application

A modern, scalable task management application built with React.js frontend and Node.js/Express backend, featuring JWT authentication, CRUD operations, and responsive design.

## 🚀 Features

### Frontend (React.js)
- ✅ **Responsive Design** - Built with TailwindCSS for mobile-first responsive UI
- ✅ **Authentication Flow** - Complete login/register with form validation
- ✅ **Protected Routes** - Dashboard and profile pages require authentication
- ✅ **Task Management** - Full CRUD operations on tasks
- ✅ **Search & Filter** - Real-time search and filtering by status, priority
- ✅ **Profile Management** - User profile viewing and editing
- ✅ **Modern UI/UX** - Clean, intuitive interface with loading states and notifications

### Backend (Node.js/Express)
- ✅ **JWT Authentication** - Secure token-based authentication
- ✅ **Password Security** - Bcrypt hashing for password protection
- ✅ **RESTful APIs** - Well-structured API endpoints
- ✅ **MongoDB Integration** - Mongoose ODM for database operations
- ✅ **Input Validation** - Server-side validation and error handling
- ✅ **CORS Support** - Cross-origin resource sharing enabled

### Security & Scalability
- ✅ **Password Hashing** - Bcrypt with salt rounds
- ✅ **JWT Middleware** - Token validation for protected routes
- ✅ **Error Handling** - Comprehensive error handling and validation
- ✅ **Modular Structure** - Organized codebase for easy scaling

## 🛠️ Tech Stack

**Frontend:**
- React.js 18
- React Router DOM (routing)
- Axios (HTTP client)
- TailwindCSS (styling)
- React Toastify (notifications)

**Backend:**
- Node.js
- Express.js
- MongoDB with Mongoose
- JWT (jsonwebtoken)
- Bcrypt.js
- CORS

## 📦 Installation & Setup

### Prerequisites
- Node.js (v14 or higher)
- MongoDB (local or MongoDB Atlas)
- Git

### Backend Setup

1. **Navigate to Backend directory:**
   ```bash
   cd Backend
   ```

2. **Install dependencies:**
   ```bash
   npm install
   ```

3. **Environment Configuration:**
   The `.env` file is already configured with:
   ```
   MONGO_URL=mongodb://127.0.0.1:27017/frontendtask
   JWT_SECRET=mysecretkey
   ```

4. **Start MongoDB:**
   - For local MongoDB: `mongod`
   - Or use MongoDB Atlas connection string

5. **Start the backend server:**
   ```bash
   npm start
   # or for development with nodemon:
   npm run dev
   ```

   Server will run on `http://localhost:5000`

### Frontend Setup

1. **Navigate to Frontend directory:**
   ```bash
   cd Frontend
   ```

2. **Install dependencies:**
   ```bash
   npm install
   ```

3. **Start the development server:**
   ```bash
   npm start
   ```

   Application will open at `http://localhost:3000`

## 🔗 API Endpoints

### Authentication Routes (`/api/auth`)
- `POST /register` - User registration
- `POST /login` - User login
- `GET /profile` - Get user profile (protected)
- `PUT /profile` - Update user profile (protected)

### Task Routes (`/api/tasks`)
- `GET /` - Get all user tasks with filtering (protected)
- `POST /` - Create new task (protected)
- `GET /:id` - Get single task (protected)
- `PUT /:id` - Update task (protected)
- `DELETE /:id` - Delete task (protected)

### Query Parameters for Tasks
- `status` - Filter by status (pending, in-progress, completed)
- `priority` - Filter by priority (low, medium, high)
- `search` - Search in title and description
- `sortBy` - Sort by field (createdAt, dueDate, title, priority, status)
- `order` - Sort order (asc, desc)

## 📱 Application Flow

1. **Landing** - Redirects to dashboard (or login if not authenticated)
2. **Authentication** - Register/Login with form validation
3. **Dashboard** - Main task management interface with:
   - Task creation form
   - Task list with edit/delete actions
   - Search and filtering sidebar
   - Responsive grid layout
4. **Profile** - User profile management
5. **Logout** - Secure logout with token cleanup

## 🔒 Security Features

- **Password Hashing**: Bcrypt with 12 salt rounds
- **JWT Tokens**: 7-day expiration with secure secret
- **Input Validation**: Both client and server-side validation
- **Protected Routes**: Middleware authentication for sensitive endpoints
- **CORS Configuration**: Proper cross-origin setup
- **Error Handling**: Secure error messages without sensitive data exposure

## 🏗️ Project Structure

```
├── Backend/
│   ├── controllers/          # Route controllers (empty - logic in routes)
│   ├── middleware/
│   │   └── auth.js          # JWT authentication middleware
│   ├── models/
│   │   ├── User.js          # User schema
│   │   └── Task.js          # Task schema
│   ├── routes/
│   │   ├── auth.js          # Authentication routes
│   │   └── tasks.js         # Task CRUD routes
│   ├── .env                 # Environment variables
│   ├── package.json         # Backend dependencies
│   └── server.js            # Express server setup
│
├── Frontend/
│   ├── public/
│   │   └── index.html       # HTML template
│   ├── src/
│   │   ├── components/
│   │   │   ├── Navbar.js    # Navigation component
│   │   │   ├── ProtectedRoute.js # Route protection
│   │   │   ├── TaskForm.js  # Task create/edit form
│   │   │   ├── TaskList.js  # Task display component
│   │   │   └── TaskFilters.js # Search and filter component
│   │   ├── context/
│   │   │   └── AuthContext.js # Authentication context
│   │   ├── pages/
│   │   │   ├── Login.js     # Login page
│   │   │   ├── Register.js  # Registration page
│   │   │   ├── Dashboard.js # Main dashboard
│   │   │   └── Profile.js   # User profile page
│   │   ├── App.js           # Main app component
│   │   ├── index.js         # React entry point
│   │   └── index.css        # Global styles with Tailwind
│   ├── package.json         # Frontend dependencies
│   ├── tailwind.config.js   # Tailwind configuration
│   └── postcss.config.js    # PostCSS configuration
│
└── README.md                # This file
```

## 🚀 Production Scaling Considerations

### Frontend Scaling
1. **Code Splitting**: Implement React.lazy() for route-based code splitting
2. **State Management**: Add Redux/Zustand for complex state management
3. **Caching**: Implement React Query for server state caching
4. **CDN**: Deploy static assets to CDN for global distribution
5. **Bundle Optimization**: Analyze and optimize bundle size
6. **PWA**: Add service workers for offline functionality

### Backend Scaling
1. **Database**: 
   - Implement database indexing for queries
   - Consider database sharding for large datasets
   - Add connection pooling
2. **Caching**: Redis for session and data caching
3. **Load Balancing**: Multiple server instances with load balancer
4. **API Rate Limiting**: Implement rate limiting middleware
5. **Monitoring**: Add logging and monitoring (Winston, Morgan)
6. **Containerization**: Docker for consistent deployments

### Infrastructure
1. **Deployment**: 
   - Frontend: Vercel, Netlify, or AWS S3 + CloudFront
   - Backend: AWS EC2, Heroku, or DigitalOcean
2. **Database**: MongoDB Atlas for managed database
3. **CI/CD**: GitHub Actions for automated deployments
4. **Environment Management**: Separate dev/staging/prod environments

## 🧪 Testing Strategy

### Frontend Testing
- Unit tests with Jest and React Testing Library
- Integration tests for user flows
- E2E tests with Cypress

### Backend Testing
- Unit tests for models and utilities
- Integration tests for API endpoints
- Load testing for performance validation

## 📝 API Documentation

For detailed API documentation with request/response examples, see the Postman collection:

### Sample API Calls

**Register User:**
```bash
POST /api/auth/register
Content-Type: application/json

{
  "name": "John Doe",
  "email": "john@example.com",
  "password": "password123"
}
```

**Create Task:**
```bash
POST /api/tasks
Authorization: Bearer <jwt_token>
Content-Type: application/json

{
  "title": "Complete project",
  "description": "Finish the task manager application",
  "priority": "high",
  "dueDate": "2024-01-15"
}
```

## 👨‍💻 Developer

This project was developed as part of a Frontend Developer Intern assignment, demonstrating:
- Full-stack development capabilities
- Modern React.js patterns and best practices
- RESTful API design and implementation
- Security-first development approach
- Scalable architecture design

## 📄 License

This project is licensed under the ISC License."# React" 
