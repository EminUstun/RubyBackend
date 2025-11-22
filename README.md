# FitLife API

A simple fitness tracking REST API built with Ruby and Sinatra.

## 🚀 Features

- **User Management**: Register and login functionality
- **Programs**: Fitness programs with different difficulty levels
- **Workouts**: Individual workout sessions within programs
- **Progress Tracking**: Track completed workouts
- **Badges**: Achievement system for milestones

## 📋 Models

1. **User** - User accounts with authentication
2. **Program** - Training programs (e.g., "30 Day Cardio")
3. **Workout** - Individual exercises within a program
4. **Progress** - User's workout completion records
5. **Badge** - Gamification rewards

## 🛠️ Tech Stack

- Ruby 3.2+
- Sinatra (Lightweight web framework)
- JSON for data storage
- In-memory database (for simplicity)

## 📦 Installation

1. Clone the repository:
```bash
git clone https://github.com/EminUstun/RubyBackend.git
cd RubyBackend
```

2. Install dependencies:
```bash
gem install sinatra sinatra-contrib webrick
```

3. Run the server:
```bash
ruby app.rb
```

The API will be available at `http://localhost:3000`

## 🔌 API Endpoints

### Authentication
- `POST /api/v1/users` - Register a new user
- `POST /api/v1/login` - Login

### Programs
- `GET /api/v1/programs` - List all programs
- `GET /api/v1/programs/:id` - Get program details with workouts

### Workouts
- `GET /api/v1/workouts` - List all workouts
- `GET /api/v1/workouts/:id` - Get workout details

### Progress
- `GET /api/v1/progresses` - List all progress records
- `POST /api/v1/progresses` - Track a workout completion

### Badges
- `GET /api/v1/badges` - List all badges

## 📝 Example Usage

### Register a User
```bash
POST http://localhost:3000/api/v1/users
Content-Type: application/json

{
  "email": "user@example.com",
  "password": "password123",
  "first_name": "John",
  "last_name": "Doe"
}
```

### Get All Programs
```bash
GET http://localhost:3000/api/v1/programs
```

### Track Workout Progress
```bash
POST http://localhost:3000/api/v1/progresses
Content-Type: application/json

{
  "workout_id": 1,
  "status": "completed",
  "completed_at": "2023-11-22T15:30:00Z"
}
```

## 🧪 Testing

You can test the API using:
- Postman
- cURL
- Any HTTP client

A Postman collection is included in the repository (`fitlife_api.postman_collection.json`).

## 📚 Project Structure

```
RubyBackend/
├── app.rb                          # Main application file
├── Gemfile                         # Dependencies
├── README.md                       # This file
├── POSTMAN_GUIDE.md               # Postman testing guide
└── fitlife_api.postman_collection.json  # Postman collection
```

## 🎓 Academic Project

This project was developed for the "Multimedia Software" course as a backend API exercise focusing on:
- RESTful API design
- Model relationships
- Authentication
- Endpoint testing

## 📄 License

This project is for educational purposes.

## 👤 Author

Emin Ustun - [LinkedIn](https://www.linkedin.com/in/eminustun)
