const express = require('express');
const router = express.Router();
const userController = require('../controller/userController');
const { protect } = require('../middleware/authMiddleware');

// User routes
router.post('/users/register', userController.registerUser);
router.post('/users/login', userController.loginUser);
router.post('/users/send-otp', userController.sendOtp);
router.post('/users/verify-otp', userController.verifyOtp);
router.get('/users/profile', protect, userController.getUserProfile);
router.put('/users/profile', protect, userController.updateUserProfile);

// Health check route
router.get('/health', (req, res) => {
  res.json({ message: 'Server is running', timestamp: new Date().toISOString() });
});

module.exports = router;
