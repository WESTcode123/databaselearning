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
    name character varying(30),
    no_of_stars integer NOT NULL,
    distance numeric(4,3),
    type text,
    diameter integer,
    confirmed boolean,
    dream_destination boolean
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
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(20) NOT NULL,
    planet_id integer NOT NULL,
    describebeauty text NOT NULL,
    landed boolean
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
    name character varying(25) NOT NULL,
    star_id integer NOT NULL,
    likedby text NOT NULL,
    visted boolean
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
-- Name: randotable; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.randotable (
    randotable_id integer NOT NULL,
    name character varying(45) NOT NULL,
    bestworkouts text NOT NULL
);


ALTER TABLE public.randotable OWNER TO freecodecamp;

--
-- Name: randotable_randotable_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.randotable_randotable_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.randotable_randotable_id_seq OWNER TO freecodecamp;

--
-- Name: randotable_randotable_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.randotable_randotable_id_seq OWNED BY public.randotable.randotable_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(30) NOT NULL,
    galaxy_id integer,
    describe text NOT NULL,
    days_seen text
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
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: randotable randotable_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.randotable ALTER COLUMN randotable_id SET DEFAULT nextval('public.randotable_randotable_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Zorvia', 250000, 2.537, 'Spiral', 120000, true, true);
INSERT INTO public.galaxy VALUES (2, 'Nebulon', 98000, 0.163, 'Irregular', 14000, true, false);
INSERT INTO public.galaxy VALUES (3, 'Quasora', 1500000, 9.250, 'Elliptical', 200000, false, true);
INSERT INTO public.galaxy VALUES (4, 'Lumina', 430000, 4.812, 'Spiral', 85000, true, false);
INSERT INTO public.galaxy VALUES (5, 'Vortexa', 760000, 6.405, 'Lenticular', 99000, false, false);
INSERT INTO public.galaxy VALUES (6, 'Astrion', 320000, 1.275, 'Elliptical', 67000, true, true);
INSERT INTO public.galaxy VALUES (7, 'Cindara', 54000, 8.031, 'Irregular', 22000, false, true);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Ashby', 1, 'A pearly white glow', true);
INSERT INTO public.moon VALUES (2, 'Bramley', 1, 'Soft green shadows', false);
INSERT INTO public.moon VALUES (3, 'Clifton', 2, 'Golden ridges that shimmer', false);
INSERT INTO public.moon VALUES (4, 'Darcy', 2, 'A calm silver surface', true);
INSERT INTO public.moon VALUES (5, 'Elwood', 3, 'Deep blue craters', false);
INSERT INTO public.moon VALUES (6, 'Fairfax', 3, 'Rose-coloured dust plains', false);
INSERT INTO public.moon VALUES (7, 'Garrick', 4, 'Sparkling icy cliffs', true);
INSERT INTO public.moon VALUES (8, 'Hartley', 4, 'Swirls of amber rock', false);
INSERT INTO public.moon VALUES (9, 'Ivybridge', 5, 'A gentle violet haze', false);
INSERT INTO public.moon VALUES (10, 'Jasper', 5, 'Speckled red valleys', true);
INSERT INTO public.moon VALUES (11, 'Kendal', 6, 'Smooth fields of frost', false);
INSERT INTO public.moon VALUES (12, 'Linden', 6, 'A halo of pale yellow light', false);
INSERT INTO public.moon VALUES (13, 'Marlow', 7, 'Dark seas of polished stone', true);
INSERT INTO public.moon VALUES (14, 'Newbury', 7, 'Bright streaks across grey plains', false);
INSERT INTO public.moon VALUES (15, 'Oakley', 8, 'Copper hills at sunrise', false);
INSERT INTO public.moon VALUES (16, 'Pembroke', 8, 'Crystal peaks that glitter', true);
INSERT INTO public.moon VALUES (17, 'Quinby', 9, 'A misty turquoise rim', false);
INSERT INTO public.moon VALUES (18, 'Radley', 9, 'Velvet-black hollows', false);
INSERT INTO public.moon VALUES (19, 'Selwyn', 10, 'Ribbons of silvery ice', true);
INSERT INTO public.moon VALUES (20, 'Thornby', 11, 'Warm orange crater walls', false);
INSERT INTO public.moon VALUES (21, 'Upton', 12, 'A quiet lavender shine', false);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Aurelia', 1, 'Oliver', true);
INSERT INTO public.planet VALUES (2, 'Brontis', 1, 'Amelia', false);
INSERT INTO public.planet VALUES (3, 'Caldera', 2, 'George', false);
INSERT INTO public.planet VALUES (4, 'Dravon', 2, 'Isla', true);
INSERT INTO public.planet VALUES (5, 'Elaris', 3, 'Harry', false);
INSERT INTO public.planet VALUES (6, 'Fenwick', 3, 'Poppy', true);
INSERT INTO public.planet VALUES (7, 'Glacia', 4, 'Jack', false);
INSERT INTO public.planet VALUES (8, 'Heliora', 4, 'Charlotte', false);
INSERT INTO public.planet VALUES (9, 'Ixion', 5, 'Alfie', true);
INSERT INTO public.planet VALUES (10, 'Jorvik', 5, 'Florence', false);
INSERT INTO public.planet VALUES (11, 'Kryos', 6, 'Arthur', true);
INSERT INTO public.planet VALUES (12, 'Lunara', 6, 'Emily', false);
INSERT INTO public.planet VALUES (13, 'Mirela', 7, 'William', true);


--
-- Data for Name: randotable; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.randotable VALUES (1, 'JOB', 'PUSHUPS');
INSERT INTO public.randotable VALUES (2, 'MARK', 'JUMPING');
INSERT INTO public.randotable VALUES (3, 'JACK', 'CURLING');


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Velora', 1, 'A bright blue star', 'Monday, Friday');
INSERT INTO public.star VALUES (2, 'Ignis', 1, 'A fiery red giant', 'Tuesday');
INSERT INTO public.star VALUES (3, 'Solenne', 2, 'A warm yellow star', 'Wednesday, Saturday');
INSERT INTO public.star VALUES (4, 'Kaelix', 3, 'A faint white dwarf', 'Thursday');
INSERT INTO public.star VALUES (5, 'Orvyn', 4, 'A flickering orange star', 'Sunday');
INSERT INTO public.star VALUES (6, 'Myra', 5, 'A young star with a silver glow', 'Monday, Thursday');
INSERT INTO public.star VALUES (7, 'Thalor', 6, 'A massive distant star', 'Friday, Sunday');


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 7, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 21, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 13, true);


--
-- Name: randotable_randotable_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.randotable_randotable_id_seq', 3, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 7, true);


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
-- Name: moon moon_describebeauty_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_describebeauty_key UNIQUE (describebeauty);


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
-- Name: planet planet_likedby_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_likedby_key UNIQUE (likedby);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: randotable randotable_bestworkouts_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.randotable
    ADD CONSTRAINT randotable_bestworkouts_key UNIQUE (bestworkouts);


--
-- Name: randotable randotable_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.randotable
    ADD CONSTRAINT randotable_name_key UNIQUE (name);


--
-- Name: randotable randotable_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.randotable
    ADD CONSTRAINT randotable_pkey PRIMARY KEY (randotable_id);


--
-- Name: star star_describe_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_describe_key UNIQUE (describe);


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

