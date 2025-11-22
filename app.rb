require 'sinatra'
require 'sinatra/json'
require 'json'

set :port, 3000
set :bind, '0.0.0.0'

# In-memory database
USERS = []
PROGRAMS = [
  { id: 1, title: '30 Day Cardio', description: 'High intensity cardio', difficulty_level: 'Intermediate' },
  { id: 2, title: 'Strength Starter', description: 'Beginner strength training', difficulty_level: 'Beginner' }
]
WORKOUTS = [
  { id: 1, title: 'Day 1: Jump Rope', description: '10 mins jump rope', duration_minutes: 10, program_id: 1 },
  { id: 2, title: 'Day 2: Running', description: '20 mins running', duration_minutes: 20, program_id: 1 },
  { id: 3, title: 'Full Body A', description: 'Squats, Pushups, Rows', duration_minutes: 45, program_id: 2 }
]
PROGRESSES = []
BADGES = []

# CORS
before do
  headers 'Access-Control-Allow-Origin' => '*',
          'Access-Control-Allow-Methods' => ['GET', 'POST', 'PUT', 'DELETE', 'OPTIONS'],
          'Access-Control-Allow-Headers' => 'Content-Type, Authorization'
end

options '*' do
  200
end

# Routes
get '/' do
  json({ message: 'FitLife API - Welcome! Server is running.' })
end

# Auth: Register
post '/api/v1/users' do
  data = JSON.parse(request.body.read)
  
  user = {
    id: USERS.length + 1,
    email: data['email'],
    password: data['password'],
    first_name: data['first_name'],
    last_name: data['last_name']
  }
  
  USERS << user
  
  json({ user: { id: user[:id], email: user[:email], first_name: user[:first_name], last_name: user[:last_name] }, token: "token_#{user[:id]}" })
end

# Auth: Login
post '/api/v1/login' do
  data = JSON.parse(request.body.read)
  
  user = USERS.find { |u| u[:email] == data['email'] && u[:password] == data['password'] }
  
  if user
    json({ user: { id: user[:id], email: user[:email], first_name: user[:first_name], last_name: user[:last_name] }, token: "token_#{user[:id]}" })
  else
    halt 401, json({ message: 'Invalid email or password' })
  end
end

# Programs
get '/api/v1/programs' do
  json(PROGRAMS)
end

get '/api/v1/programs/:id' do
  program = PROGRAMS.find { |p| p[:id] == params[:id].to_i }
  halt 404, json({ error: 'Not found' }) unless program
  
  workouts = WORKOUTS.select { |w| w[:program_id] == program[:id] }
  json(program.merge(workouts: workouts))
end

# Workouts
get '/api/v1/workouts' do
  json(WORKOUTS)
end

get '/api/v1/workouts/:id' do
  workout = WORKOUTS.find { |w| w[:id] == params[:id].to_i }
  halt 404, json({ error: 'Not found' }) unless workout
  json(workout)
end

# Progress
get '/api/v1/progresses' do
  json(PROGRESSES)
end

post '/api/v1/progresses' do
  data = JSON.parse(request.body.read)
  
  progress = {
    id: PROGRESSES.length + 1,
    user_id: 1,
    workout_id: data['workout_id'],
    status: data['status'] || 'started',
    completed_at: data['completed_at']
  }
  
  PROGRESSES << progress
  json(progress)
end

# PUT: Update Progress
put '/api/v1/progresses/:id' do
  data = JSON.parse(request.body.read)
  progress = PROGRESSES.find { |p| p[:id] == params[:id].to_i }
  
  halt 404, json({ error: 'Progress not found' }) unless progress
  
  progress[:status] = data['status'] if data['status']
  progress[:completed_at] = data['completed_at'] if data['completed_at']
  
  json(progress)
end

# DELETE: Delete Progress
delete '/api/v1/progresses/:id' do
  progress = PROGRESSES.find { |p| p[:id] == params[:id].to_i }
  
  halt 404, json({ error: 'Progress not found' }) unless progress
  
  PROGRESSES.delete(progress)
  json({ message: 'Progress deleted successfully', deleted_id: params[:id].to_i })
end

# Badges
get '/api/v1/badges' do
  json(BADGES)
end

puts "="*50
puts "FitLife API Started!"
puts "Server running at http://localhost:3000"
puts "Test it: http://localhost:3000"
puts "="*50
