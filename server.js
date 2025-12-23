const express = require('express');
const cors = require('cors');
const dotenv = require('dotenv');

// Load environment variables
dotenv.config();

// Create Express app
const app = express();
const PORT = process.env.PORT || 3001;

// Middleware
app.use(cors());
app.use(express.json());

// Import recommendation routes
const recommendationRoutes = require('./src/recommendation/recommendation.routes');
app.use('/api/recommendations', recommendationRoutes);

// Import quiz generator routes
const quizGeneratorRoutes = require('./src/quiz-generator/quiz-generator.routes');
app.use('/api/quizzes', quizGeneratorRoutes);

// Health check endpoint
app.get('/health', (req, res) => {
  res.status(200).json({ status: 'OK', message: 'AI Engine is running' });
});

// Start server
app.listen(PORT, () => {
  console.log(`AI Engine server is running on port ${PORT}`);
});

module.exports = app;