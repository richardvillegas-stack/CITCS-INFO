# Fix Admin Login Plan

## Problem Analysis
The admin login is failing with:
- `ERR_CONNECTION_REFUSED` on port 8000 - Backend not running
- `500 Internal Server Error` - When backend runs but has issues

## Current Architecture
- Frontend: Vite React app on port 8080
- Backend: Node.js Express on port 8000
- Database: MySQL (XAMPP) with `citcs` database

## Root Causes
1. Backend server not started
2. Dependencies not installed in backend folder
3. MySQL may not be running or database not imported
4. No admin user exists in the `users` table
5. Database connection may be failing

## Solution Plan

### Step 1: Install Backend Dependencies
- Run `npm install` in backend directory to install all dependencies
- Dependencies: express, mysql2, cors, cookie-parser, express-session, etc.

### Step 2: Start MySQL (XAMPP)
- User needs to ensure XAMPP MySQL is running
- Ensure `citcs` database exists with `users` table

### Step 3: Create Admin User
- Insert admin user into `users` table with:
  - role: 'admin' or 'super_admin'
  - is_active: 1
  - password: plain text or SHA-256 hash

### Step 4: Start Backend Server
- Run `npm start` in backend directory
- Server should listen on port 8000

### Step 5: Test Login
- Verify backend is accessible
- Test login with admin credentials

## Files That May Need Updates
1. `backend/server.js` - Check database connection config
2. `src/pages/AdminLogin.tsx` - Already looks correct, but may need error handling updates

## Expected Outcome
- Backend running on port 8000
- MySQL connected to `citcs` database
- Admin login returns success
- Session persists across browser sessions
