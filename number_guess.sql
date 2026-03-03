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
-- Name: guess; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.guess (
    guess_id integer NOT NULL,
    username character varying(22) NOT NULL,
    best_game integer NOT NULL,
    games_played integer NOT NULL
);


ALTER TABLE public.guess OWNER TO freecodecamp;

--
-- Name: guess_guess_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.guess_guess_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.guess_guess_id_seq OWNER TO freecodecamp;

--
-- Name: guess_guess_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.guess_guess_id_seq OWNED BY public.guess.guess_id;


--
-- Name: guess guess_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.guess ALTER COLUMN guess_id SET DEFAULT nextval('public.guess_guess_id_seq'::regclass);


--
-- Data for Name: guess; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.guess VALUES (2, 'Michael', 8, 1);
INSERT INTO public.guess VALUES (1, 'John', 14, 4);
INSERT INTO public.guess VALUES (3, 'Mario', 10, 2);
INSERT INTO public.guess VALUES (5, 'user_1772495962874', 260, 2);
INSERT INTO public.guess VALUES (4, 'user_1772495962875', 154, 5);
INSERT INTO public.guess VALUES (7, 'user_1772496162171', 310, 2);
INSERT INTO public.guess VALUES (6, 'user_1772496162172', 18, 5);


--
-- Name: guess_guess_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.guess_guess_id_seq', 1, true);


--
-- Name: guess guess_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.guess
    ADD CONSTRAINT guess_pkey PRIMARY KEY (guess_id);


--
-- PostgreSQL database dump complete
--

