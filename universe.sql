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

DROP DATABASE universe;
--
-- Name: universe; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE universe WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE universe OWNER TO freecodecamp;

\connect universe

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
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(50) NOT NULL,
    age_in_millians_of_years integer,
    quantity integer,
    distance_from_earth numeric(5,2),
    description text,
    has_life boolean,
    is_spherical boolean,
    galaxy_type_id integer
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_galaxy_id_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: galaxy_type; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy_type (
    galaxy_type_id integer NOT NULL,
    name character varying(50) NOT NULL,
    description text
);


ALTER TABLE public.galaxy_type OWNER TO freecodecamp;

--
-- Name: galaxy_type_galaxy_type_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_type_galaxy_type_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_type_galaxy_type_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_type_galaxy_type_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_type_galaxy_type_id_seq OWNED BY public.galaxy_type.galaxy_type_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(50) NOT NULL,
    age_in_millians_of_years integer,
    quantity integer,
    distance_from_earth numeric(5,2),
    description text,
    has_life boolean,
    is_spherical boolean,
    planet_id integer
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_moon_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_moon_id_seq OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_moon_id_seq OWNED BY public.moon.moon_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(50) NOT NULL,
    age_in_millians_of_years integer,
    quantity integer,
    distance_from_earth numeric(5,2),
    description text,
    has_life boolean,
    is_spherical boolean,
    star_id integer
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_planet_id_seq OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_planet_id_seq OWNED BY public.planet.planet_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(50) NOT NULL,
    age_in_millians_of_years integer,
    quantity integer,
    distance_from_earth numeric(5,2),
    description text,
    has_life boolean,
    is_spherical boolean,
    galaxy_id integer
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_star_id_seq OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_star_id_seq OWNED BY public.star.star_id;


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: galaxy_type galaxy_type_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy_type ALTER COLUMN galaxy_type_id SET DEFAULT nextval('public.galaxy_type_galaxy_type_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'galaxy name one', 10, 5, 12.23, 'this is first galaxy', true, true, 1);
INSERT INTO public.galaxy VALUES (2, 'galaxy name two', 12, 8, 12.66, 'this is second galaxy', false, true, 1);
INSERT INTO public.galaxy VALUES (3, 'galaxy name three', 44, 9, 66.36, 'this is third galaxy', true, false, 2);
INSERT INTO public.galaxy VALUES (4, 'galaxy name four', 7, 55, 12.41, 'this is fourth galaxy', true, true, 2);
INSERT INTO public.galaxy VALUES (5, 'galaxy name five', 7, 4, 1.14, 'this is fifth galaxy', false, false, 3);
INSERT INTO public.galaxy VALUES (6, 'galaxy name six', 11, 12, 1.23, 'this is sixth galaxy', false, true, 3);


--
-- Data for Name: galaxy_type; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy_type VALUES (1, 'gtnameone', 'this is first name for galaxy type one');
INSERT INTO public.galaxy_type VALUES (2, 'gtnametwo', 'this is first name for galaxy type two');
INSERT INTO public.galaxy_type VALUES (3, 'gtnamethree', 'this is first name for galaxy type three');


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'moon one', 12, 889, 56.36, 'this is first moon', true, true, 11);
INSERT INTO public.moon VALUES (2, 'moon two', 15, 750, 45.21, 'this is second moon', false, true, 1);
INSERT INTO public.moon VALUES (3, 'moon three', 18, 620, 38.45, 'this is third moon', true, false, 1);
INSERT INTO public.moon VALUES (4, 'moon four', 21, 540, 42.67, 'this is fourth moon', false, true, 2);
INSERT INTO public.moon VALUES (5, 'moon five', 24, 680, 49.32, 'this is fifth moon', true, true, 2);
INSERT INTO public.moon VALUES (6, 'moon six', 27, 710, 51.48, 'this is sixth moon', false, false, 3);
INSERT INTO public.moon VALUES (7, 'moon seven', 30, 830, 58.73, 'this is seventh moon', true, true, 3);
INSERT INTO public.moon VALUES (8, 'moon eight', 33, 920, 62.14, 'this is eighth moon', false, true, 4);
INSERT INTO public.moon VALUES (9, 'moon nine', 36, 480, 35.89, 'this is ninth moon', true, false, 4);
INSERT INTO public.moon VALUES (10, 'moon ten', 39, 570, 41.26, 'this is tenth moon', false, true, 5);
INSERT INTO public.moon VALUES (11, 'moon eleven', 42, 640, 47.53, 'this is eleventh moon', true, true, 5);
INSERT INTO public.moon VALUES (12, 'moon twelve', 45, 730, 53.68, 'this is twelfth moon', false, false, 6);
INSERT INTO public.moon VALUES (13, 'moon thirteen', 48, 810, 59.74, 'this is thirteenth moon', true, true, 6);
INSERT INTO public.moon VALUES (14, 'moon fourteen', 51, 900, 65.29, 'this is fourteenth moon', false, true, 7);
INSERT INTO public.moon VALUES (15, 'moon fifteen', 54, 520, 39.47, 'this is fifteenth moon', true, false, 8);
INSERT INTO public.moon VALUES (16, 'moon sixteen', 57, 610, 44.82, 'this is sixteenth moon', false, true, 9);
INSERT INTO public.moon VALUES (17, 'moon seventeen', 60, 700, 50.91, 'this is seventeenth moon', true, true, 10);
INSERT INTO public.moon VALUES (18, 'moon eighteen', 63, 790, 57.36, 'this is eighteenth moon', false, false, 10);
INSERT INTO public.moon VALUES (19, 'moon nineteen', 66, 870, 63.42, 'this is nineteenth moon', true, true, 11);
INSERT INTO public.moon VALUES (20, 'moon twenty', 69, 950, 68.75, 'this is twentieth moon', false, true, 12);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'planet one', 12, 55, 3.36, 'this is first planet', true, false, 1);
INSERT INTO public.planet VALUES (2, 'planet two', 15, 60, 4.25, 'this is second planet', false, true, 1);
INSERT INTO public.planet VALUES (3, 'planet three', 20, 45, 5.78, 'this is third planet', true, true, 1);
INSERT INTO public.planet VALUES (4, 'planet four', 25, 70, 6.42, 'this is fourth planet', false, true, 2);
INSERT INTO public.planet VALUES (5, 'planet five', 30, 80, 7.91, 'this is fifth planet', true, false, 2);
INSERT INTO public.planet VALUES (6, 'planet six', 35, 90, 8.54, 'this is sixth planet', false, true, 2);
INSERT INTO public.planet VALUES (7, 'planet seven', 40, 100, 9.63, 'this is seventh planet', true, true, 3);
INSERT INTO public.planet VALUES (8, 'planet eight', 45, 110, 10.27, 'this is eighth planet', false, false, 3);
INSERT INTO public.planet VALUES (9, 'planet nine', 50, 120, 11.48, 'this is ninth planet', true, true, 4);
INSERT INTO public.planet VALUES (10, 'planet ten', 55, 130, 12.76, 'this is tenth planet', false, true, 4);
INSERT INTO public.planet VALUES (11, 'planet eleven', 60, 140, 13.89, 'this is eleventh planet', true, false, 5);
INSERT INTO public.planet VALUES (12, 'planet twelve', 65, 150, 14.92, 'this is twelfth planet', false, true, 6);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'star one', 12, 6, 1.11, 'this is first star', true, true, 6);
INSERT INTO public.star VALUES (2, 'star two', 55, 99, 1.23, 'this is second star', false, false, 5);
INSERT INTO public.star VALUES (3, 'star three', 10, 98, 56.36, 'this is third star', true, false, 4);
INSERT INTO public.star VALUES (4, 'star four', 89, 777, 77.96, 'this is fourth star', false, false, 3);
INSERT INTO public.star VALUES (5, 'star five', 77, 12, 1.03, 'this is fifth star', true, false, 2);
INSERT INTO public.star VALUES (6, 'star six', 10, 222, 6.36, 'this is sixth star', true, true, 1);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: galaxy_type_galaxy_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_type_galaxy_type_id_seq', 3, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: galaxy galaxy_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name_key UNIQUE (name);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: galaxy_type galaxy_type_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy_type
    ADD CONSTRAINT galaxy_type_name_key UNIQUE (name);


--
-- Name: galaxy_type galaxy_type_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy_type
    ADD CONSTRAINT galaxy_type_pkey PRIMARY KEY (galaxy_type_id);


--
-- Name: moon moon_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_name_key UNIQUE (name);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_name_key UNIQUE (name);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: star star_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_name_key UNIQUE (name);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: galaxy galaxy_galaxy_type_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_galaxy_type_id_fkey FOREIGN KEY (galaxy_type_id) REFERENCES public.galaxy_type(galaxy_type_id);


--
-- Name: moon moon_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet planet_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

