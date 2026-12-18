--
-- PostgreSQL database dump
--

-- Dumped from database version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)
-- Dumped by pg_dump version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)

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

DROP DATABASE number_guess;
--
-- Name: number_guess; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE number_guess WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE number_guess OWNER TO freecodecamp;

\connect number_guess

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

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: games; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.games (
    user_id integer,
    number_of_guesses integer NOT NULL,
    game_id integer NOT NULL
);


ALTER TABLE public.games OWNER TO freecodecamp;

--
-- Name: games_game_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.games_game_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.games_game_id_seq OWNER TO freecodecamp;

--
-- Name: games_game_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.games_game_id_seq OWNED BY public.games.game_id;


--
-- Name: users; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.users (
    user_id integer NOT NULL,
    username character varying(22) NOT NULL
);


ALTER TABLE public.users OWNER TO freecodecamp;

--
-- Name: users_user_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.users_user_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.users_user_id_seq OWNER TO freecodecamp;

--
-- Name: users_user_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.users_user_id_seq OWNED BY public.users.user_id;


--
-- Name: games game_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games ALTER COLUMN game_id SET DEFAULT nextval('public.games_game_id_seq'::regclass);


--
-- Name: users user_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users ALTER COLUMN user_id SET DEFAULT nextval('public.users_user_id_seq'::regclass);


--
-- Data for Name: games; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.games VALUES (6, 8, 8);
INSERT INTO public.games VALUES (15, 906, 9);
INSERT INTO public.games VALUES (16, 530, 10);
INSERT INTO public.games VALUES (15, 258, 11);
INSERT INTO public.games VALUES (15, 227, 12);
INSERT INTO public.games VALUES (15, 279, 13);
INSERT INTO public.games VALUES (17, 98, 14);
INSERT INTO public.games VALUES (18, 207, 15);
INSERT INTO public.games VALUES (17, 954, 16);
INSERT INTO public.games VALUES (17, 150, 17);
INSERT INTO public.games VALUES (17, 292, 18);
INSERT INTO public.games VALUES (19, 516, 19);
INSERT INTO public.games VALUES (20, 327, 20);
INSERT INTO public.games VALUES (19, 635, 21);
INSERT INTO public.games VALUES (19, 728, 22);
INSERT INTO public.games VALUES (19, 350, 23);
INSERT INTO public.games VALUES (21, 219, 24);
INSERT INTO public.games VALUES (21, 898, 25);
INSERT INTO public.games VALUES (22, 896, 26);
INSERT INTO public.games VALUES (22, 669, 27);
INSERT INTO public.games VALUES (21, 758, 28);
INSERT INTO public.games VALUES (21, 163, 29);
INSERT INTO public.games VALUES (21, 81, 30);
INSERT INTO public.games VALUES (23, 344, 31);
INSERT INTO public.games VALUES (23, 84, 32);
INSERT INTO public.games VALUES (24, 454, 33);
INSERT INTO public.games VALUES (24, 605, 34);
INSERT INTO public.games VALUES (23, 581, 35);
INSERT INTO public.games VALUES (23, 801, 36);
INSERT INTO public.games VALUES (23, 787, 37);


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.users VALUES (6, 'Dan');
INSERT INTO public.users VALUES (14, 'Arshaq');
INSERT INTO public.users VALUES (15, 'user_1797629561069');
INSERT INTO public.users VALUES (16, 'user_1797629561068');
INSERT INTO public.users VALUES (17, 'user_1797629598348');
INSERT INTO public.users VALUES (18, 'user_1797629598347');
INSERT INTO public.users VALUES (19, 'user_1797629704126');
INSERT INTO public.users VALUES (20, 'user_1797629704125');
INSERT INTO public.users VALUES (21, 'user_1797629982637');
INSERT INTO public.users VALUES (22, 'user_1797629982636');
INSERT INTO public.users VALUES (23, 'user_1797630204025');
INSERT INTO public.users VALUES (24, 'user_1797630204024');


--
-- Name: games_game_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.games_game_id_seq', 37, true);


--
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.users_user_id_seq', 24, true);


--
-- Name: games games_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_pkey PRIMARY KEY (game_id);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (user_id);


--
-- Name: users users_username_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_username_key UNIQUE (username);


--
-- Name: games games_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(user_id);


--
-- PostgreSQL database dump complete
--

