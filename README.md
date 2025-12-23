# AI-Based E-Learning Platform

A personalized course platform that recommends learning paths and quizzes using AI technologies.

## Features

- Personalized course recommendations using AI
- Adaptive difficulty quiz generator
- User progress tracking
- Modern web interface with Next.js
- Secure authentication
- Backend API with NestJS
- PostgreSQL database for data storage

## Tech Stack

- **Frontend**: Next.js
- **Backend**: Node.js (NestJS)
- **Database**: PostgreSQL
- **AI**: TensorFlow Recommenders + OpenAI GPT
- **Authentication**: JWT-based authentication

## Project Structure

```
├── client/          # Next.js frontend
├── server/          # NestJS backend
└── ai-engine/       # AI recommendation and quiz generation
```

## Prerequisites

- Node.js (v16 or higher)
- PostgreSQL
- npm or yarn

## Installation

1. Clone the repository:
   ```
   git clone <repository-url>
   cd ai-elearning-platform
   ```

2. Install dependencies for all services:
   ```
   # Install client dependencies
   cd client
   npm install
   cd ..
   
   # Install server dependencies
   cd server
   npm install
   cd ..
   
   # Install AI engine dependencies
   cd ai-engine
   npm install
   cd ..
   ```

## Setup Database

1. Create a PostgreSQL database:
   ```sql
   CREATE DATABASE elearning_db;
   CREATE USER elearning_user WITH ENCRYPTED PASSWORD 'elearning_password';
   GRANT ALL PRIVILEGES ON DATABASE elearning_db TO elearning_user;
   ```

## Configuration

### Backend (server)

Create a `.env` file in the `server` directory:

```
DATABASE_HOST=localhost
DATABASE_PORT=5432
DATABASE_USERNAME=elearning_user
DATABASE_PASSWORD=elearning_password
DATABASE_NAME=elearning_db
JWT_SECRET=your-jwt-secret-key
PORT=3000
```

### AI Engine

Create a `.env` file in the `ai-engine` directory:

```
OPENAI_API_KEY=your-openai-api-key
PORT=3001
```

## Running the Application

### Development Mode

1. Start the backend server:
   ```
   cd server
   npm run start:dev
   ```

2. Start the AI engine:
   ```
   cd ai-engine
   npm start
   ```

3. Start the frontend:
   ```
   cd client
   npm run dev
   ```

The application will be available at:
- Frontend: http://localhost:3000
- Backend API: http://localhost:3000/api
- AI Engine: http://localhost:3001

### Production Mode

1. Build all services:
   ```
   npm run build
   ```

2. Start all services:
   ```
   npm start
   ```

## Testing

### Frontend Testing

```bash
cd client
npm run test
```

### Backend Testing

```bash
cd server
npm run test
```

### AI Engine Testing

```bash
cd ai-engine
npm run test
```

## API Endpoints

### Authentication
- `POST /auth/register` - Register a new user
- `POST /auth/login` - Login user

### Users
- `GET /users/:id` - Get user profile
- `PATCH /users/:id` - Update user profile

### Courses
- `GET /courses` - Get all courses
- `GET /courses/:id` - Get course by ID

### Enrollments
- `POST /enrollments` - Enroll in a course
- `GET /users/:id/enrollments` - Get user enrollments
- `PATCH /enrollments/:id` - Update enrollment progress

### AI Recommendations
- `POST /api/recommendations/courses` - Get course recommendations
- `POST /api/recommendations/quizzes` - Get quiz recommendations

### AI Quiz Generation
- `POST /api/quizzes/generate` - Generate a quiz
- `POST /api/quizzes/adapt` - Adapt quiz difficulty

## Deployment

### Using Docker (Recommended)

1. Build Docker images:
   ```
   docker-compose build
   ```

2. Run the application:
   ```
   docker-compose up -d
   ```

### Manual Deployment

1. Build for production:
   ```
   npm run build
   ```

2. Set environment variables on your server

3. Start the services:
   ```
   npm start
   ```

## Contributing

1. Fork the repository
2. Create a feature branch
3. Commit your changes
4. Push to the branch
5. Create a pull request

## License

This project is licensed under the MIT License.