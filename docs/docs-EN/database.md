# Database Documentation

## Overview
The **EntreEstudantes** database was designed to be simple, secure, and
scalable, supporting a university student connection platform with a strong
focus on privacy, mutual consent, and data integrity.

The system follows a **relational database model**, ensuring organized data
structures and long-term maintainability.

---

## Database Objectives
- Store only essential user information
- Separate sensitive data from public data
- Enable compatibility generation based on interests
- Facilitate future system expansion
- Ensure data security and privacy

---

## Design Principles
- **Separation of concerns** (authentication ≠ profile)
- **Data minimization**
- **Privacy by default**
- **Consent-driven interactions**
- **Future extensibility**
- **Relational consistency**

---

## Core Entities

### User
Responsible for user identity and authentication-related data.

**Responsibilities:**
- User authentication
- Account management
- Access control

---

### Profile
Stores personal information that becomes visible to other users **only
when compatibility criteria are met**.

**Responsibilities:**
- User presentation
- Basic personal data
- Public preferences

---

### Interest
Represents interests available on the platform, grouped into system-defined
categories.

**Initial categories:**
- Music
- Hobbies
- Movies
- Series

---

### UserInterest
Linking entity that connects users and interests through a many-to-many
relationship.

**Responsibilities:**
- Associate users with interests
- Support compatibility calculation

---

### Match
Records affinity interactions between users using a silent like mechanism.

**Responsibilities:**
- Store individual likes
- Determine mutual compatibility
- Control compatible profile visibility

---

## Relationships
- One user has **one profile**
- One user can have **multiple interests**
- One interest can be linked to **multiple users**
- A match involves **two users**

---

## Security and Privacy
- Passwords are never stored in plain text
- Sensitive data is not publicly exposed
- Profiles are only visible when compatibility rules are met
- Data access follows the **principle of least privilege**

---

## Data Lifecycle
- Accounts are created with a registration timestamp
- Profiles become visible only after compatibility validation
- Users may delete their accounts at any time
- Data may be temporarily retained for integrity and auditing purposes

---

## Scalability and Evolution
The database structure supports:
- Adding new interest categories
- Expanding interaction types
- Future reporting or moderation systems
- Long-term project maintenance

---

## Final Notes
This database was designed to support both a short-term experimental project
and a long-term scalable platform, always prioritizing security, simplicity,
and user experience.

