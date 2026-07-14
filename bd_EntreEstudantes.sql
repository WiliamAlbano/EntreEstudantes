-- =========================================================
-- ENTREESTUDANTES DATABASE
-- PostgreSQL
-- =========================================================

-- =========================================================
-- ENUMS
-- =========================================================

CREATE TYPE gender_enum AS ENUM (
    'male',
    'female'
);

CREATE TYPE looking_for_enum AS ENUM (
    'friendship',
    'networking',
    'serious_relationship'
);

CREATE TYPE notification_type_enum AS ENUM (
    'new_match',
    'new_message',
    'profile_visit',
    'favorite',
    'like'
);

-- =========================================================
-- USERS
-- =========================================================

CREATE TABLE users (
    id BIGSERIAL PRIMARY KEY,

    name VARCHAR(120) NOT NULL,

    email VARCHAR(255) UNIQUE NOT NULL,

    password_hash TEXT NOT NULL,

    date_of_birth DATE NOT NULL,

    university VARCHAR(120) NOT NULL,

    course VARCHAR(120) NOT NULL,

    study_year SMALLINT NOT NULL,

    created_at TIMESTAMP DEFAULT NOW(),

    updated_at TIMESTAMP DEFAULT NOW(),

    is_active BOOLEAN DEFAULT TRUE
);

-- =========================================================
-- PROFILE
-- =========================================================

CREATE TABLE profile (
    user_id BIGINT PRIMARY KEY
        REFERENCES users(id)
        ON DELETE CASCADE,

    bio TEXT,

    instagram VARCHAR(120),

    gender gender_enum NOT NULL,

    looking_for looking_for_enum NOT NULL,

    profile_picture TEXT
);

-- =========================================================
-- FOODS
-- =========================================================

CREATE TABLE foods (
    id SERIAL PRIMARY KEY,

    name VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE user_foods (
    user_id BIGINT
        REFERENCES users(id)
        ON DELETE CASCADE,

    food_id INT
        REFERENCES foods(id)
        ON DELETE CASCADE,

    PRIMARY KEY(user_id, food_id)
);

-- =========================================================
-- HOBBIES
-- =========================================================

CREATE TABLE hobbies (
    id SERIAL PRIMARY KEY,

    name VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE user_hobbies (
    user_id BIGINT
        REFERENCES users(id)
        ON DELETE CASCADE,

    hobby_id INT
        REFERENCES hobbies(id)
        ON DELETE CASCADE,

    PRIMARY KEY(user_id, hobby_id)
);

-- =========================================================
-- MUSICIANS
-- =========================================================

CREATE TABLE musicians (
    id SERIAL PRIMARY KEY,

    name VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE user_musicians (
    user_id BIGINT
        REFERENCES users(id)
        ON DELETE CASCADE,

    musician_id INT
        REFERENCES musicians(id)
        ON DELETE CASCADE,

    PRIMARY KEY(user_id, musician_id)
);

-- =========================================================
-- IDEAL DATES
-- =========================================================

CREATE TABLE ideal_dates (
    id SERIAL PRIMARY KEY,

    name VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE user_ideal_dates (
    user_id BIGINT
        REFERENCES users(id)
        ON DELETE CASCADE,

    ideal_date_id INT
        REFERENCES ideal_dates(id)
        ON DELETE CASCADE,

    PRIMARY KEY(user_id, ideal_date_id)
);

-- =========================================================
-- LIKES
-- =========================================================

CREATE TABLE likes (
    id BIGSERIAL PRIMARY KEY,

    user_id BIGINT NOT NULL
        REFERENCES users(id)
        ON DELETE CASCADE,

    liked_user_id BIGINT NOT NULL
        REFERENCES users(id)
        ON DELETE CASCADE,

    created_at TIMESTAMP DEFAULT NOW(),

    UNIQUE(user_id, liked_user_id),

    CHECK(user_id <> liked_user_id)
);

-- =========================================================
-- MATCHES
-- =========================================================

CREATE TABLE matches (
    id BIGSERIAL PRIMARY KEY,

    user_id_1 BIGINT NOT NULL
        REFERENCES users(id)
        ON DELETE CASCADE,

    user_id_2 BIGINT NOT NULL
        REFERENCES users(id)
        ON DELETE CASCADE,

    compatibility_score NUMERIC(5,2) NOT NULL,

    created_at TIMESTAMP DEFAULT NOW(),

    CHECK(user_id_1 <> user_id_2),

    CHECK(user_id_1 < user_id_2),

    UNIQUE(user_id_1, user_id_2)
);

-- =========================================================
-- FAVORITES
-- =========================================================

CREATE TABLE favorites (
    id BIGSERIAL PRIMARY KEY,

    user_id BIGINT NOT NULL
        REFERENCES users(id)
        ON DELETE CASCADE,

    favorite_user_id BIGINT NOT NULL
        REFERENCES users(id)
        ON DELETE CASCADE,

    created_at TIMESTAMP DEFAULT NOW(),

    UNIQUE(user_id, favorite_user_id)
);

-- =========================================================
-- PROFILE VISITS
-- =========================================================

CREATE TABLE profile_visits (
    id BIGSERIAL PRIMARY KEY,

    visitor_id BIGINT NOT NULL
        REFERENCES users(id)
        ON DELETE CASCADE,

    visited_user_id BIGINT NOT NULL
        REFERENCES users(id)
        ON DELETE CASCADE,

    created_at TIMESTAMP DEFAULT NOW(),

    CHECK(visitor_id <> visited_user_id)
);

-- =========================================================
-- CONVERSATIONS
-- =========================================================

CREATE TABLE conversations (
    id BIGSERIAL PRIMARY KEY,

    match_id BIGINT UNIQUE NOT NULL
        REFERENCES matches(id)
        ON DELETE CASCADE,

    created_at TIMESTAMP DEFAULT NOW()
);

-- =========================================================
-- MESSAGES
-- =========================================================

CREATE TABLE messages (
    id BIGSERIAL PRIMARY KEY,

    conversation_id BIGINT NOT NULL
        REFERENCES conversations(id)
        ON DELETE CASCADE,

    sender_id BIGINT NOT NULL
        REFERENCES users(id)
        ON DELETE CASCADE,

    content TEXT NOT NULL,

    is_read BOOLEAN DEFAULT FALSE,

    created_at TIMESTAMP DEFAULT NOW()
);

-- =========================================================
-- NOTIFICATIONS
-- =========================================================

CREATE TABLE notifications (
    id BIGSERIAL PRIMARY KEY,

    user_id BIGINT NOT NULL
        REFERENCES users(id)
        ON DELETE CASCADE,

    type notification_type_enum NOT NULL,

    reference_id BIGINT,

    is_read BOOLEAN DEFAULT FALSE,

    created_at TIMESTAMP DEFAULT NOW()
);

-- =========================================================
-- BLOCKED USERS
-- =========================================================

CREATE TABLE blocked_users (
    id BIGSERIAL PRIMARY KEY,

    blocker_id BIGINT NOT NULL
        REFERENCES users(id)
        ON DELETE CASCADE,

    blocked_id BIGINT NOT NULL
        REFERENCES users(id)
        ON DELETE CASCADE,

    created_at TIMESTAMP DEFAULT NOW(),

    UNIQUE(blocker_id, blocked_id)
);

-- =========================================================
-- SESSIONS
-- =========================================================

CREATE TABLE sessions (
    id BIGSERIAL PRIMARY KEY,

    user_id BIGINT NOT NULL
        REFERENCES users(id)
        ON DELETE CASCADE,

    token TEXT NOT NULL,

    expires_at TIMESTAMP NOT NULL
);

-- =========================================================
-- ACCOUNT DELETIONS
-- =========================================================

CREATE TABLE account_deletions (
    user_id BIGINT PRIMARY KEY
        REFERENCES users(id)
        ON DELETE CASCADE,

    deleted_at TIMESTAMP DEFAULT NOW(),

    reason TEXT
);

-- =========================================================
-- FOODS DATA
-- =========================================================

INSERT INTO foods (name) VALUES
('moamba_de_galinha'),
('calulu'),
('mufete'),
('funge_com_ovo_e_chourico'),
('cabidela'),
('lasanha'),
('bacalhau_com_natas'),
('funge_de_bombo'),
('funge_de_milho'),
('funge_misto'),
('churrasco_brasileiro'),
('outro');

-- =========================================================
-- HOBBIES DATA
-- =========================================================

INSERT INTO hobbies (name) VALUES
('brazilian_jiu_jitsu'),
('kick_boxing'),
('boxe'),
('cantar'),
('pintar'),
('dancar'),
('correr'),
('treinar'),
('outro');

-- =========================================================
-- MUSICIANS DATA
-- =========================================================

INSERT INTO musicians (name) VALUES
('carlos_burity'),
('anselmo_ralph'),
('edgar_domingos'),
('ana_joyce'),
('edmazia_mayombe'),
('perola'),
('outro');

-- =========================================================
-- IDEAL DATES DATA
-- =========================================================

INSERT INTO ideal_dates (name) VALUES
('cinema'),
('restaurante'),
('corrida_na_ilha'),
('pequinique'),
('viagem_provincial'),
('fim_de_semana_no_mussulo'),
('viagem_intercontinental'),
('gym_date'),
('outro');
