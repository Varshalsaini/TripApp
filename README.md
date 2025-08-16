# Flutter Auth App with JWT Token Integration

This is a full-stack authentication application with Flutter frontend and Node.js backend, integrated with JWT token authentication.

## Features

- **Backend**: Node.js + Express + MongoDB + JWT
- **Frontend**: Flutter with Material Design 3
- **Authentication**: JWT token-based authentication
- **Security**: Password hashing with bcrypt
- **State Management**: Provider pattern (ready for implementation)

## Project Structure

```
App/
├── backend/                 # Node.js backend
│   ├── controller/         # User controller with JWT
│   ├── middleware/         # JWT authentication middleware
│   ├── model/             # User model with password hashing
│   ├── routes/            # API routes
│   ├── server.js          # Express server
│   └── .env               # Environment variables (create this)
├── frontend/               # Flutter app
│   ├── lib/
│   │   ├── models/        # User model
│   │   ├── screens/       # UI screens
│   │   └── services/      # API and auth services
│   └── pubspec.yaml       # Flutter dependencies
└── README.md              # This file
```

## Setup Instructions

### Backend Setup

1. **Navigate to backend directory:**
   ```bash
   cd backend
   ```

2. **Install dependencies:**
   ```bash
   npm install
   ```

3. **Create .env file** in the backend directory:
   ```env
   JWT_SECRET=7981830047bcb9fb065fe76095020a8dc0bb75ec148100f77739fdd54d14f2a67ed69167efee2734115d573d68eb314c8358683ffb777bad8c2692879df5e15c
   MONGO_URI=mongodb://localhost:27017/flutter_app
   PORT=5000
   NODE_ENV=development
   ```

4. **Start MongoDB** (make sure MongoDB is running)

5. **Start the server:**
   ```bash
   npm start
   ```

The backend will run on `http://localhost:5000`

### Frontend Setup

1. **Navigate to frontend directory:**
   ```bash
   cd frontend
   ```

2. **Install Flutter dependencies:**
   ```bash
   flutter pub get
   ```

3. **Run the app:**
   ```bash
   flutter run
   ```

## JWT Token Integration

### What Can We Do With JWT Tokens

JWT tokens enable:

1. **Authentication**: Verify user identity without storing sessions
2. **Authorization**: Control access to protected resources
3. **Stateless Sessions**: No server-side session storage needed
4. **Cross-Platform**: Same token works across web, mobile, desktop
5. **User Profile Access**: Get user data from token payload
6. **Secure API Calls**: Include token in headers for authenticated requests
7. **Token Inspection**: Decode and view token contents
8. **Token Management**: Refresh, validate, and manage token lifecycle
9. **Security**: Tamper-proof tokens with expiration
10. **Scalability**: No database queries for authentication

### JWT Token Structure
```
Header.Payload.Signature
```

**Header**: Algorithm and token type
**Payload**: User data (claims) like user ID, expiration, etc.
**Signature**: Verifies token hasn't been tampered with

### Token Claims Example
```json
{
  "id": "507f1f77bcf86cd799439011",
  "iat": 1640995200,
  "exp": 1643587200
}
```

### Backend JWT Implementation

The JWT token is integrated in the following backend files:

- **`backend/controller/userController.js`**: Generates JWT tokens on login/register
- **`backend/middleware/authMiddleware.js`**: Verifies JWT tokens for protected routes
- **`backend/model/User.js`**: User schema with password hashing

### Frontend JWT Implementation

The JWT token integration is prepared in:

- **`frontend/lib/services/api_service.dart`**: Handles API calls with JWT tokens
- **`frontend/lib/services/auth_service.dart`**: Manages authentication state
- **`frontend/lib/models/user.dart`**: User data model
- **`frontend/lib/services/jwt_utils.dart`**: JWT token utilities and decoding
- **`frontend/lib/screens/token_info_screen.dart`**: Token inspection screen

## API Endpoints

### Public Routes
- `POST /api/users/register` - User registration
- `POST /api/users/login` - User login

### Protected Routes (require JWT token)
- `GET /api/users/profile` - Get user profile
- `PUT /api/users/profile` - Update user profile

## JWT Token Flow

1. **Registration**: User registers → JWT token generated and returned
2. **Login**: User logs in → JWT token generated and returned
3. **Authentication**: Token stored locally and sent with each request
4. **Protected Routes**: Token verified in middleware before access

## Security Features

- **Password Hashing**: Bcrypt with salt rounds
- **JWT Secret**: Secure random string stored in environment variables
- **Token Expiration**: 30 days
- **Input Validation**: Email format, password length, etc.

## Current Status

The app is set up with:
- ✅ Backend JWT integration complete
- ✅ Frontend structure ready
- ✅ Basic UI screens implemented
- ⏳ Frontend JWT integration (needs dependencies)
- ⏳ State management implementation

## Next Steps

To complete the JWT integration:

1. **Install Flutter dependencies:**
   ```bash
   cd frontend
   flutter pub get
   ```

2. **The app will automatically:**
   - Handle JWT tokens from the backend
   - Store tokens securely
   - Send tokens with authenticated requests
   - Manage user sessions

## Troubleshooting

### Common Issues

1. **JWT_SECRET not found**: Make sure the .env file exists in the backend directory
2. **MongoDB connection**: Ensure MongoDB is running
3. **Port conflicts**: Change PORT in .env if 5000 is occupied

### Testing the API

You can test the backend API endpoints using tools like Postman or curl:

```bash
# Register a user
curl -X POST http://localhost:5000/api/users/register \
  -H "Content-Type: application/json" \
  -d '{"name":"Test User","email":"test@example.com","password":"password123"}'

# Login
curl -X POST http://localhost:5000/api/users/login \
  -H "Content-Type: application/json" \
  -d '{"email":"test@example.com","password":"password123"}'
```

## Dependencies

### Backend
- express
- mongoose
- bcryptjs
- jsonwebtoken
- cors
- dotenv

### Frontend
- flutter
- http
- provider (for state management)
- shared_preferences (for token storage)

## License

This project is for educational purposes.
