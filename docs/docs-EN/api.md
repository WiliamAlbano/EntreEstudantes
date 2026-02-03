# 🌐 API Documentation

## Overview
The **EntreEstudantes** API manages authentication, user profiles,
interests, compatibility, and matches, following strong principles
of privacy, consent, and security.

The API follows a **RESTful** design and returns responses in **JSON**.

---

## API Principles
- Stateless architecture
- Token-based authentication
- Clear separation of responsibilities
- Permission-controlled access
- Sensitive data protected by default

---

## Authentication

### Register
**POST** `/auth/register`

Creates a new user account.

---

### Login
**POST** `/auth/login`

Authenticates the user and returns an access token.

---

### Logout
**POST** `/auth/logout`

Invalidates the current token.

---

## User

### Get authenticated user
**GET** `/users/me`

Returns basic account information.

---

### Delete account
**DELETE** `/users/me`

Soft deletes the user account.

---

## Profile

### Create or update profile
**POST** `/profile`

Creates or updates the authenticated user's profile.

---

### View compatible profile
**GET** `/profiles/{id}`

Returns another user's profile **only if compatibility exists**.

---

## Interests

### List interests
**GET** `/interests`

---

### Set user interests
**POST** `/interests`

---

## Compatibility & Match

### List compatible profiles
**GET** `/matches/compatible`

---

### Silent like
**POST** `/matches/like`

---

## 🔍 Filters
**GET** `/filters`

---

## Security
- Token required for protected routes
- Input validation on all endpoints
- Rate limiting to prevent abuse

---

### Delete account
**DELETE** `/users/me`

Safely removes the user account (soft delete).

**Notes:**
- The account becomes inaccessible immediately
- Data may be temporarily retained for system integrity

---
## Final Notes
This API was designed to be simple, secure, and extensible, supporting
both short-term experimentation and long-term scalability.

