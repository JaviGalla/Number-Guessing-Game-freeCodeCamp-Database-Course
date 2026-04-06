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
-- Name: users; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.users (
    user_id integer NOT NULL,
    username character varying(22) NOT NULL,
    games_played integer NOT NULL,
    best_game integer NOT NULL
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
-- Name: users user_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users ALTER COLUMN user_id SET DEFAULT nextval('public.users_user_id_seq'::regclass);


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.users VALUES (24, 'user_1775475932035', 2, 267);
INSERT INTO public.users VALUES (5, 'user_1775474844672', 1, 844);
INSERT INTO public.users VALUES (6, 'user_1775474844671', 1, 388);
INSERT INTO public.users VALUES (7, 'Ash', 1, 2);
INSERT INTO public.users VALUES (4, 'John Cena', 2, 2);
INSERT INTO public.users VALUES (23, 'user_1775475932036', 5, 143);
INSERT INTO public.users VALUES (9, 'user_1775474964806', 2, 55);
INSERT INTO public.users VALUES (8, 'user_1775474964807', 5, 193);
INSERT INTO public.users VALUES (11, 'user_1775475096193', 2, 441);
INSERT INTO public.users VALUES (26, 'user_1775475968988', 2, 238);
INSERT INTO public.users VALUES (10, 'user_1775475096194', 5, 320);
INSERT INTO public.users VALUES (12, 'Johnny Palmera', 1, 2);
INSERT INTO public.users VALUES (13, 'John Cen', 0, 999999);
INSERT INTO public.users VALUES (14, 'Derbi_Antorcha', 1, 9);
INSERT INTO public.users VALUES (25, 'user_1775475968989', 5, 124);
INSERT INTO public.users VALUES (16, 'user_1775475605705', 2, 530);
INSERT INTO public.users VALUES (15, 'user_1775475605706', 5, 2);
INSERT INTO public.users VALUES (18, 'user_1775475672560', 2, 252);
INSERT INTO public.users VALUES (17, 'user_1775475672561', 5, 227);
INSERT INTO public.users VALUES (20, 'user_1775475792433', 2, 304);
INSERT INTO public.users VALUES (19, 'user_1775475792434', 5, 402);
INSERT INTO public.users VALUES (22, 'user_1775475911773', 2, 631);
INSERT INTO public.users VALUES (21, 'user_1775475911774', 5, 173);


--
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.users_user_id_seq', 26, true);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (user_id);


--
-- PostgreSQL database dump complete
--

