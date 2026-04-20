# Fixed: HTTP 401 Unauthorized Error on Admin Pages

## Problem
When logging in and accessing admin pages like `/admin/organizations`, you got:
```
HTTP 401 Unauthorized
Error: "Unauthorized"
```

The browser console showed:
```
fetchData error: Error: HTTP 401 {"error":"Unauthorized"}
at db.ts:101
at async getSession (db.ts:148)
```

## Root Cause
The backend login endpoint (`/admin/login`) was setting `req.session.admin` but **not saving the session before responding**. This meant:

1. User logs in successfully
2. Session is created in memory
3. Response is sent **before** the session is persisted
4. Next request to `/admin/api/dashboard` finds no session data
5. Server returns 401 Unauthorized

## Solution Applied
Updated `backend/server.js` in the `handleLogin()` function to **explicitly save the session**:

```javascript
// Before (broken):
req.session.admin = { ... };
res.json({ success: true, user: req.session.admin });

// After (fixed):
req.session.admin = { ... };
req.session.save((err) => {
  if (err) {
    return res.status(500).json({ error: "Session save failed" });
  }
  res.json({ success: true, user: req.session.admin });
});
```

This ensures the session is **persisted to memory** before sending the response back to the client.

## How to Verify the Fix

### Quick Test
1. Navigate to `http://127.0.0.1:8080/admin/login`
2. Log in with admin credentials:
   - Email: `citcsinfo2026@gmail.com`
   - Password: `Admin@123`
3. You should be redirected to `/admin/dashboard`
4. Click on "Organizations" or navigate to `/admin/organizations`
5. The page should load WITHOUT the 401 error

### Check the Console
In the browser's DevTools console, you should see:
```javascript
session check {success: true, data: {admin: {...}}}
```

Instead of:
```javascript
fetchData error: Error: HTTP 401 {"error":"Unauthorized"}
```

## Technical Details
- **File Modified**: `backend/server.js` (line 351-357)
- **Method**: `handleLogin()` function
- **Change**: Added `req.session.save()` callback before sending response
- **Impact**: Session is now properly persisted, allowing subsequent API calls to authenticate successfully

## Backend Status
- Backend is running on port 8000 ✓
- Session middleware configured with 4-hour expiry ✓
- CORS configured to allow credentials ✓
- Session saving fix applied ✓

## Next Steps If Issues Persist

If you still see 401 errors after logging in:

1. **Clear browser cookies**: Open DevTools → Application → Cookies → Delete cookies for `127.0.0.1`
2. **Restart backend**: Stop and restart the Node.js server to clear in-memory sessions
3. **Check database**: Ensure test admin user exists (see setup-database.js)

---

**Fix Date**: February 22, 2026  
**Status**: ✅ RESOLVED
