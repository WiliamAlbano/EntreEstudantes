--
-- PostgreSQL database dump
--

\restrict Vxo8yLWenNd54j4NJ5eyxbAaQmBla8p4HGLJyM2ha8yrPS0fbkrYPs4a7y6vwCP

-- Dumped from database version 16.11 (Ubuntu 16.11-0ubuntu0.24.04.1)
-- Dumped by pg_dump version 16.11 (Ubuntu 16.11-0ubuntu0.24.04.1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: uuid-ossp; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS "uuid-ossp" WITH SCHEMA public;


--
-- Name: EXTENSION "uuid-ossp"; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION "uuid-ossp" IS 'generate universally unique identifiers (UUIDs)';


--
-- Name: deletion_reason; Type: TYPE; Schema: public; Owner: walbano
--

CREATE TYPE public.deletion_reason AS ENUM (
    'nao_gostei_do_site',
    'poucos_matches',
    'problemas_tecnicos',
    'encontrei_alguem',
    'assedio'
);


ALTER TYPE public.deletion_reason OWNER TO walbano;

--
-- Name: foods; Type: TYPE; Schema: public; Owner: walbano
--

CREATE TYPE public.foods AS ENUM (
    'moamba_de_galinha',
    'calulu',
    'mufete',
    'funge_com_ovo_e_chourico',
    'cabidela',
    'lasanha',
    'bacalhau_com_natas',
    'funge_de_bombo',
    'funge_de_milho',
    'funge_misto',
    'churrasco_brasileiro',
    'outro'
);


ALTER TYPE public.foods OWNER TO walbano;

--
-- Name: gender_type; Type: TYPE; Schema: public; Owner: walbano
--

CREATE TYPE public.gender_type AS ENUM (
    'homem',
    'mulher',
    'prefiro nao responder'
);


ALTER TYPE public.gender_type OWNER TO walbano;

--
-- Name: hobbies; Type: TYPE; Schema: public; Owner: walbano
--

CREATE TYPE public.hobbies AS ENUM (
    'brazilian_jiu_jitsu',
    'kick_boxing',
    'boxe',
    'cantar',
    'pintar',
    'dancar',
    'correr',
    'treinar',
    'outro'
);


ALTER TYPE public.hobbies OWNER TO walbano;

--
-- Name: ideal_date; Type: TYPE; Schema: public; Owner: walbano
--

CREATE TYPE public.ideal_date AS ENUM (
    'cinema',
    'restaurante',
    'corrida_na_ilha',
    'pequinique',
    'viagem_provincial',
    'fim_de_semana_no_mussulo',
    'viagem_intercontinental',
    'gym_date',
    'outro'
);


ALTER TYPE public.ideal_date OWNER TO walbano;

--
-- Name: looking_for; Type: TYPE; Schema: public; Owner: walbano
--

CREATE TYPE public.looking_for AS ENUM (
    'amizade',
    'relacionamento_serio'
);


ALTER TYPE public.looking_for OWNER TO walbano;

--
-- Name: musicians; Type: TYPE; Schema: public; Owner: walbano
--

CREATE TYPE public.musicians AS ENUM (
    'carlos_burity',
    'anselmo_ralph',
    'edgar_domingos',
    'ana_joyce',
    'edmazia_mayombe',
    'perola',
    'outro'
);


ALTER TYPE public.musicians OWNER TO walbano;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: account_deletions; Type: TABLE; Schema: public; Owner: walbano
--

CREATE TABLE public.account_deletions (
    id integer NOT NULL,
    user_id integer NOT NULL,
    deleted_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    reason public.deletion_reason NOT NULL
);


ALTER TABLE public.account_deletions OWNER TO walbano;

--
-- Name: account_deletions_id_seq; Type: SEQUENCE; Schema: public; Owner: walbano
--

CREATE SEQUENCE public.account_deletions_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.account_deletions_id_seq OWNER TO walbano;

--
-- Name: account_deletions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: walbano
--

ALTER SEQUENCE public.account_deletions_id_seq OWNED BY public.account_deletions.id;


--
-- Name: blocked_users; Type: TABLE; Schema: public; Owner: walbano
--

CREATE TABLE public.blocked_users (
    id integer NOT NULL,
    blocker_id integer NOT NULL,
    blocked_id integer NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT no_self_block CHECK ((blocker_id <> blocked_id))
);


ALTER TABLE public.blocked_users OWNER TO walbano;

--
-- Name: blocked_users_id_seq; Type: SEQUENCE; Schema: public; Owner: walbano
--

CREATE SEQUENCE public.blocked_users_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.blocked_users_id_seq OWNER TO walbano;

--
-- Name: blocked_users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: walbano
--

ALTER SEQUENCE public.blocked_users_id_seq OWNED BY public.blocked_users.id;


--
-- Name: interests; Type: TABLE; Schema: public; Owner: walbano
--

CREATE TABLE public.interests (
    id integer NOT NULL,
    music public.musicians NOT NULL,
    music_other character varying(50),
    food public.foods NOT NULL,
    food_other character varying(50),
    hobbie public.hobbies NOT NULL,
    hobbie_other character varying(50),
    ideal_date public.ideal_date NOT NULL,
    ideal_date_other character varying(50),
    CONSTRAINT food_other_check CHECK ((((food = 'outro'::public.foods) AND (food_other IS NOT NULL)) OR ((food <> 'outro'::public.foods) AND (food_other IS NULL)))),
    CONSTRAINT hobbie_other_check CHECK ((((hobbie = 'outro'::public.hobbies) AND (hobbie_other IS NOT NULL)) OR ((hobbie <> 'outro'::public.hobbies) AND (hobbie_other IS NULL)))),
    CONSTRAINT ideal_date_other_check CHECK ((((ideal_date = 'outro'::public.ideal_date) AND (ideal_date_other IS NOT NULL)) OR ((ideal_date <> 'outro'::public.ideal_date) AND (ideal_date_other IS NULL)))),
    CONSTRAINT music_other_check CHECK ((((music = 'outro'::public.musicians) AND (music_other IS NOT NULL)) OR ((music <> 'outro'::public.musicians) AND (music_other IS NULL))))
);


ALTER TABLE public.interests OWNER TO walbano;

--
-- Name: interests_id_seq; Type: SEQUENCE; Schema: public; Owner: walbano
--

CREATE SEQUENCE public.interests_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.interests_id_seq OWNER TO walbano;

--
-- Name: interests_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: walbano
--

ALTER SEQUENCE public.interests_id_seq OWNED BY public.interests.id;


--
-- Name: likes; Type: TABLE; Schema: public; Owner: walbano
--

CREATE TABLE public.likes (
    id integer NOT NULL,
    user_id integer NOT NULL,
    liked_user_id integer NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT no_self_like CHECK ((user_id <> liked_user_id))
);


ALTER TABLE public.likes OWNER TO walbano;

--
-- Name: likes_id_seq; Type: SEQUENCE; Schema: public; Owner: walbano
--

CREATE SEQUENCE public.likes_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.likes_id_seq OWNER TO walbano;

--
-- Name: likes_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: walbano
--

ALTER SEQUENCE public.likes_id_seq OWNED BY public.likes.id;


--
-- Name: matches; Type: TABLE; Schema: public; Owner: walbano
--

CREATE TABLE public.matches (
    id integer NOT NULL,
    user_id_1 integer NOT NULL,
    user_id_2 integer NOT NULL,
    compatibility_score numeric,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT matches_compatibility_score_check CHECK (((compatibility_score >= (0)::numeric) AND (compatibility_score <= (1)::numeric))),
    CONSTRAINT no_self_match CHECK ((user_id_1 <> user_id_2)),
    CONSTRAINT ordered_match CHECK ((user_id_1 < user_id_2))
);


ALTER TABLE public.matches OWNER TO walbano;

--
-- Name: matches_id_seq; Type: SEQUENCE; Schema: public; Owner: walbano
--

CREATE SEQUENCE public.matches_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.matches_id_seq OWNER TO walbano;

--
-- Name: matches_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: walbano
--

ALTER SEQUENCE public.matches_id_seq OWNED BY public.matches.id;


--
-- Name: profile; Type: TABLE; Schema: public; Owner: walbano
--

CREATE TABLE public.profile (
    user_id integer NOT NULL,
    bio text,
    instagram text,
    macth_limit integer DEFAULT 0,
    gender public.gender_type NOT NULL,
    intentions public.looking_for NOT NULL,
    CONSTRAINT profile_macth_limit_check CHECK ((macth_limit >= 0))
);


ALTER TABLE public.profile OWNER TO walbano;

--
-- Name: sessions; Type: TABLE; Schema: public; Owner: walbano
--

CREATE TABLE public.sessions (
    id integer NOT NULL,
    user_id integer NOT NULL,
    token uuid DEFAULT public.uuid_generate_v4() NOT NULL,
    expires_at timestamp with time zone NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE public.sessions OWNER TO walbano;

--
-- Name: sessions_id_seq; Type: SEQUENCE; Schema: public; Owner: walbano
--

CREATE SEQUENCE public.sessions_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.sessions_id_seq OWNER TO walbano;

--
-- Name: sessions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: walbano
--

ALTER SEQUENCE public.sessions_id_seq OWNED BY public.sessions.id;


--
-- Name: user_interests; Type: TABLE; Schema: public; Owner: walbano
--

CREATE TABLE public.user_interests (
    user_id integer NOT NULL,
    interests_id integer NOT NULL
);


ALTER TABLE public.user_interests OWNER TO walbano;

--
-- Name: users; Type: TABLE; Schema: public; Owner: walbano
--

CREATE TABLE public.users (
    id integer NOT NULL,
    email character varying(100) NOT NULL,
    name character varying(150) NOT NULL,
    username character varying(150) NOT NULL,
    password_hash character varying(255) NOT NULL,
    is_active boolean DEFAULT true,
    university character varying(150) NOT NULL,
    course character varying(150) NOT NULL,
    study_year integer,
    age integer NOT NULL,
    date_of_birth date NOT NULL,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT users_age_check CHECK ((age >= 18)),
    CONSTRAINT users_study_year_check CHECK (((study_year >= 1) AND (study_year <= 5)))
);


ALTER TABLE public.users OWNER TO walbano;

--
-- Name: users_id_seq; Type: SEQUENCE; Schema: public; Owner: walbano
--

CREATE SEQUENCE public.users_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.users_id_seq OWNER TO walbano;

--
-- Name: users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: walbano
--

ALTER SEQUENCE public.users_id_seq OWNED BY public.users.id;


--
-- Name: account_deletions id; Type: DEFAULT; Schema: public; Owner: walbano
--

ALTER TABLE ONLY public.account_deletions ALTER COLUMN id SET DEFAULT nextval('public.account_deletions_id_seq'::regclass);


--
-- Name: blocked_users id; Type: DEFAULT; Schema: public; Owner: walbano
--

ALTER TABLE ONLY public.blocked_users ALTER COLUMN id SET DEFAULT nextval('public.blocked_users_id_seq'::regclass);


--
-- Name: interests id; Type: DEFAULT; Schema: public; Owner: walbano
--

ALTER TABLE ONLY public.interests ALTER COLUMN id SET DEFAULT nextval('public.interests_id_seq'::regclass);


--
-- Name: likes id; Type: DEFAULT; Schema: public; Owner: walbano
--

ALTER TABLE ONLY public.likes ALTER COLUMN id SET DEFAULT nextval('public.likes_id_seq'::regclass);


--
-- Name: matches id; Type: DEFAULT; Schema: public; Owner: walbano
--

ALTER TABLE ONLY public.matches ALTER COLUMN id SET DEFAULT nextval('public.matches_id_seq'::regclass);


--
-- Name: sessions id; Type: DEFAULT; Schema: public; Owner: walbano
--

ALTER TABLE ONLY public.sessions ALTER COLUMN id SET DEFAULT nextval('public.sessions_id_seq'::regclass);


--
-- Name: users id; Type: DEFAULT; Schema: public; Owner: walbano
--

ALTER TABLE ONLY public.users ALTER COLUMN id SET DEFAULT nextval('public.users_id_seq'::regclass);


--
-- Data for Name: account_deletions; Type: TABLE DATA; Schema: public; Owner: walbano
--

COPY public.account_deletions (id, user_id, deleted_at, reason) FROM stdin;
\.


--
-- Data for Name: blocked_users; Type: TABLE DATA; Schema: public; Owner: walbano
--

COPY public.blocked_users (id, blocker_id, blocked_id, created_at) FROM stdin;
\.


--
-- Data for Name: interests; Type: TABLE DATA; Schema: public; Owner: walbano
--

COPY public.interests (id, music, music_other, food, food_other, hobbie, hobbie_other, ideal_date, ideal_date_other) FROM stdin;
\.


--
-- Data for Name: likes; Type: TABLE DATA; Schema: public; Owner: walbano
--

COPY public.likes (id, user_id, liked_user_id, created_at) FROM stdin;
\.


--
-- Data for Name: matches; Type: TABLE DATA; Schema: public; Owner: walbano
--

COPY public.matches (id, user_id_1, user_id_2, compatibility_score, created_at) FROM stdin;
\.


--
-- Data for Name: profile; Type: TABLE DATA; Schema: public; Owner: walbano
--

COPY public.profile (user_id, bio, instagram, macth_limit, gender, intentions) FROM stdin;
\.


--
-- Data for Name: sessions; Type: TABLE DATA; Schema: public; Owner: walbano
--

COPY public.sessions (id, user_id, token, expires_at, created_at) FROM stdin;
\.


--
-- Data for Name: user_interests; Type: TABLE DATA; Schema: public; Owner: walbano
--

COPY public.user_interests (user_id, interests_id) FROM stdin;
\.


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: walbano
--

COPY public.users (id, email, name, username, password_hash, is_active, university, course, study_year, age, date_of_birth, created_at, updated_at) FROM stdin;
\.


--
-- Name: account_deletions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: walbano
--

SELECT pg_catalog.setval('public.account_deletions_id_seq', 1, false);


--
-- Name: blocked_users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: walbano
--

SELECT pg_catalog.setval('public.blocked_users_id_seq', 1, false);


--
-- Name: interests_id_seq; Type: SEQUENCE SET; Schema: public; Owner: walbano
--

SELECT pg_catalog.setval('public.interests_id_seq', 1, false);


--
-- Name: likes_id_seq; Type: SEQUENCE SET; Schema: public; Owner: walbano
--

SELECT pg_catalog.setval('public.likes_id_seq', 1, false);


--
-- Name: matches_id_seq; Type: SEQUENCE SET; Schema: public; Owner: walbano
--

SELECT pg_catalog.setval('public.matches_id_seq', 1, false);


--
-- Name: sessions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: walbano
--

SELECT pg_catalog.setval('public.sessions_id_seq', 1, false);


--
-- Name: users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: walbano
--

SELECT pg_catalog.setval('public.users_id_seq', 1, false);


--
-- Name: account_deletions account_deletions_pkey; Type: CONSTRAINT; Schema: public; Owner: walbano
--

ALTER TABLE ONLY public.account_deletions
    ADD CONSTRAINT account_deletions_pkey PRIMARY KEY (id);


--
-- Name: account_deletions account_deletions_user_id_key; Type: CONSTRAINT; Schema: public; Owner: walbano
--

ALTER TABLE ONLY public.account_deletions
    ADD CONSTRAINT account_deletions_user_id_key UNIQUE (user_id);


--
-- Name: blocked_users blocked_users_pkey; Type: CONSTRAINT; Schema: public; Owner: walbano
--

ALTER TABLE ONLY public.blocked_users
    ADD CONSTRAINT blocked_users_pkey PRIMARY KEY (id);


--
-- Name: interests interests_pkey; Type: CONSTRAINT; Schema: public; Owner: walbano
--

ALTER TABLE ONLY public.interests
    ADD CONSTRAINT interests_pkey PRIMARY KEY (id);


--
-- Name: likes likes_pkey; Type: CONSTRAINT; Schema: public; Owner: walbano
--

ALTER TABLE ONLY public.likes
    ADD CONSTRAINT likes_pkey PRIMARY KEY (id);


--
-- Name: matches matches_pkey; Type: CONSTRAINT; Schema: public; Owner: walbano
--

ALTER TABLE ONLY public.matches
    ADD CONSTRAINT matches_pkey PRIMARY KEY (id);


--
-- Name: profile profile_instagram_key; Type: CONSTRAINT; Schema: public; Owner: walbano
--

ALTER TABLE ONLY public.profile
    ADD CONSTRAINT profile_instagram_key UNIQUE (instagram);


--
-- Name: profile profile_pkey; Type: CONSTRAINT; Schema: public; Owner: walbano
--

ALTER TABLE ONLY public.profile
    ADD CONSTRAINT profile_pkey PRIMARY KEY (user_id);


--
-- Name: sessions sessions_pkey; Type: CONSTRAINT; Schema: public; Owner: walbano
--

ALTER TABLE ONLY public.sessions
    ADD CONSTRAINT sessions_pkey PRIMARY KEY (id);


--
-- Name: sessions sessions_token_key; Type: CONSTRAINT; Schema: public; Owner: walbano
--

ALTER TABLE ONLY public.sessions
    ADD CONSTRAINT sessions_token_key UNIQUE (token);


--
-- Name: blocked_users unique_block; Type: CONSTRAINT; Schema: public; Owner: walbano
--

ALTER TABLE ONLY public.blocked_users
    ADD CONSTRAINT unique_block UNIQUE (blocker_id, blocked_id);


--
-- Name: likes unique_like; Type: CONSTRAINT; Schema: public; Owner: walbano
--

ALTER TABLE ONLY public.likes
    ADD CONSTRAINT unique_like UNIQUE (user_id, liked_user_id);


--
-- Name: matches unique_match; Type: CONSTRAINT; Schema: public; Owner: walbano
--

ALTER TABLE ONLY public.matches
    ADD CONSTRAINT unique_match UNIQUE (user_id_1, user_id_2);


--
-- Name: user_interests user_interests_pkey; Type: CONSTRAINT; Schema: public; Owner: walbano
--

ALTER TABLE ONLY public.user_interests
    ADD CONSTRAINT user_interests_pkey PRIMARY KEY (user_id, interests_id);


--
-- Name: users users_email_key; Type: CONSTRAINT; Schema: public; Owner: walbano
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_email_key UNIQUE (email);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: walbano
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- Name: users users_username_key; Type: CONSTRAINT; Schema: public; Owner: walbano
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_username_key UNIQUE (username);


--
-- Name: account_deletions account_deletions_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: walbano
--

ALTER TABLE ONLY public.account_deletions
    ADD CONSTRAINT account_deletions_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: blocked_users blocked_users_blocked_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: walbano
--

ALTER TABLE ONLY public.blocked_users
    ADD CONSTRAINT blocked_users_blocked_id_fkey FOREIGN KEY (blocked_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: blocked_users blocked_users_blocker_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: walbano
--

ALTER TABLE ONLY public.blocked_users
    ADD CONSTRAINT blocked_users_blocker_id_fkey FOREIGN KEY (blocker_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: likes likes_liked_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: walbano
--

ALTER TABLE ONLY public.likes
    ADD CONSTRAINT likes_liked_user_id_fkey FOREIGN KEY (liked_user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: likes likes_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: walbano
--

ALTER TABLE ONLY public.likes
    ADD CONSTRAINT likes_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: matches matches_user_id_1_fkey; Type: FK CONSTRAINT; Schema: public; Owner: walbano
--

ALTER TABLE ONLY public.matches
    ADD CONSTRAINT matches_user_id_1_fkey FOREIGN KEY (user_id_1) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: matches matches_user_id_2_fkey; Type: FK CONSTRAINT; Schema: public; Owner: walbano
--

ALTER TABLE ONLY public.matches
    ADD CONSTRAINT matches_user_id_2_fkey FOREIGN KEY (user_id_2) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: profile profile_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: walbano
--

ALTER TABLE ONLY public.profile
    ADD CONSTRAINT profile_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: sessions sessions_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: walbano
--

ALTER TABLE ONLY public.sessions
    ADD CONSTRAINT sessions_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: user_interests user_interests_interests_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: walbano
--

ALTER TABLE ONLY public.user_interests
    ADD CONSTRAINT user_interests_interests_id_fkey FOREIGN KEY (interests_id) REFERENCES public.interests(id) ON DELETE CASCADE;


--
-- Name: user_interests user_interests_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: walbano
--

ALTER TABLE ONLY public.user_interests
    ADD CONSTRAINT user_interests_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- PostgreSQL database dump complete
--

\unrestrict Vxo8yLWenNd54j4NJ5eyxbAaQmBla8p4HGLJyM2ha8yrPS0fbkrYPs4a7y6vwCP

