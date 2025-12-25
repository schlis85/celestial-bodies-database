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
-- Name: black_holes; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.black_holes (
    black_holes_id integer NOT NULL,
    name character varying(30) NOT NULL,
    has_life boolean
);


ALTER TABLE public.black_holes OWNER TO freecodecamp;

--
-- Name: black_holes_black_hole_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.black_holes_black_hole_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.black_holes_black_hole_id_seq OWNER TO freecodecamp;

--
-- Name: black_holes_black_hole_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.black_holes_black_hole_id_seq OWNED BY public.black_holes.black_holes_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(30) NOT NULL,
    description text,
    galaxy_type character varying(30),
    age_in_millions_of_years integer
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_celestial_body_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_celestial_body_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_celestial_body_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_celestial_body_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_celestial_body_id_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(30) NOT NULL,
    has_life boolean,
    moon_type character varying(30),
    age_in_millions_of_years integer,
    planet character varying(30),
    planet_id integer
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_celestial_body_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_celestial_body_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_celestial_body_id_seq OWNER TO freecodecamp;

--
-- Name: moon_celestial_body_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_celestial_body_id_seq OWNED BY public.moon.moon_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(30) NOT NULL,
    number_of_moons numeric(10,0),
    has_life boolean,
    planet_type character varying(30),
    star character varying(30),
    star_id integer
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_celestial_body_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_celestial_body_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_celestial_body_id_seq OWNER TO freecodecamp;

--
-- Name: planet_celestial_body_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_celestial_body_id_seq OWNED BY public.planet.planet_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(30) NOT NULL,
    description text,
    star_type character varying(30),
    age_in_millions_of_years integer,
    galaxy character varying(30),
    galaxy_id integer
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_celestial_body_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_celestial_body_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_celestial_body_id_seq OWNER TO freecodecamp;

--
-- Name: star_celestial_body_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_celestial_body_id_seq OWNED BY public.star.star_id;


--
-- Name: black_holes black_holes_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.black_holes ALTER COLUMN black_holes_id SET DEFAULT nextval('public.black_holes_black_hole_id_seq'::regclass);


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_celestial_body_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_celestial_body_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_celestial_body_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_celestial_body_id_seq'::regclass);


--
-- Data for Name: black_holes; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.black_holes VALUES (1, 'Sagittarius A', false);
INSERT INTO public.black_holes VALUES (2, 'M87*', false);
INSERT INTO public.black_holes VALUES (3, 'Cygnus X-1', false);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'The Milky Way is the galaxy that includes the Solar System, with the name describing the galaxys appearance from Earth - a hazy band of light seen in the night sky formed from stars in other arms of the galaxy, which are so far away that they cannot be individually distinguished by the naked eye', 'barred spiral galaxy', 13600);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'The Andromeda Galaxy is the nearest major galaxy to the Milky Way. ', 'barred spiral galaxy', 5000);
INSERT INTO public.galaxy VALUES (3, 'Alcyoneus', 't has the second-largest extent of radio structure of any radio galaxy identified', 'giant radio galaxy', 6000);
INSERT INTO public.galaxy VALUES (4, 'Barnard', 'It is similar in structure and composition to the Small Magellanic Cloud. It is about 7,000 light-years in diameter.', 'barred irregular galaxy', 10000);
INSERT INTO public.galaxy VALUES (5, 'Blinking', 'located 83 million light-years away in the constellation Serpens (the Snake). It was discovered by German-British astronomer William Herschel on 14 April 1785.', 'grand design spiral galaxy', 83);
INSERT INTO public.galaxy VALUES (6, 'Circinus', 'The galaxy is undergoing tumultuous changes, as rings of gas are likely being ejected from the galaxy.', 'Type II Seyfert galaxy', 10000);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'moon', false, 'rocky', 4510, 'Earth', 1);
INSERT INTO public.moon VALUES (2, 'Metis', false, 'Inner (Regular)', 4500, 'Jupiter', 5);
INSERT INTO public.moon VALUES (3, 'Adrastea', false, 'Inner (Regular)', 4500, 'Jupiter', 5);
INSERT INTO public.moon VALUES (4, 'Amalthea', false, 'Inner (Regular)', 4500, 'Jupiter', 5);
INSERT INTO public.moon VALUES (5, 'Themisto', false, 'Irregular (Prograde)', 4500, 'Jupiter', 5);
INSERT INTO public.moon VALUES (6, 'Carme', false, 'Carme Group', 4500, 'Jupiter', 5);
INSERT INTO public.moon VALUES (7, 'Pasiphae', false, 'Pasiphae Group', 4500, 'Jupiter', 5);
INSERT INTO public.moon VALUES (8, 'Sinope', false, 'Pasiphae Group (Irregular', 4500, 'Jupiter', 5);
INSERT INTO public.moon VALUES (9, 'Titan', false, 'Titanian', 4500, 'Saturn', 6);
INSERT INTO public.moon VALUES (10, 'Iapetus', false, 'Major Icy', 4500, 'Saturn', 6);
INSERT INTO public.moon VALUES (11, 'Albiorix', false, 'Gallic Group', 4500, 'Saturn', 6);
INSERT INTO public.moon VALUES (12, 'Miranda', false, 'Major', 4500, 'Uranus', 7);
INSERT INTO public.moon VALUES (13, 'Umbriel', false, 'Major', 4500, 'Uranus', 7);
INSERT INTO public.moon VALUES (14, 'Titania', false, 'Major', 4500, 'Uranus', 7);
INSERT INTO public.moon VALUES (15, 'Perdita', false, 'Inner', 4500, 'Uranus', 7);
INSERT INTO public.moon VALUES (16, 'Mab', false, 'Inner', 4500, 'Uranus', 7);
INSERT INTO public.moon VALUES (17, 'Trinculo', false, 'Irregular', 4500, 'Uranus', 7);
INSERT INTO public.moon VALUES (18, 'Neptune', false, 'Inner', 4500, 'Neptune', 8);
INSERT INTO public.moon VALUES (19, 'Despina', false, 'Inner', 4500, 'Neptune', 8);
INSERT INTO public.moon VALUES (20, 'Halimede', false, 'Irregular', 4500, 'Neptune', 8);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Earth', 1, true, 'terrestrial', 'Sun', 3);
INSERT INTO public.planet VALUES (2, 'Mercury', 0, false, 'terrestrial', 'Sun', 3);
INSERT INTO public.planet VALUES (3, 'Venus', 0, false, 'terrestial', 'Sun', 3);
INSERT INTO public.planet VALUES (4, 'Mars', 2, false, 'terrestrial', 'Sun', 3);
INSERT INTO public.planet VALUES (5, 'Jupiter', 95, false, 'gas giant', 'Sun', 3);
INSERT INTO public.planet VALUES (6, 'Saturn', 274, false, 'gas giant', 'Sun', 3);
INSERT INTO public.planet VALUES (7, 'Uranus', 29, false, 'gas giant', 'Sun', 3);
INSERT INTO public.planet VALUES (8, 'Neptune', 16, false, 'gas giant', 'Sun', 3);
INSERT INTO public.planet VALUES (9, 'Aldebaran b', 0, false, 'gas giant', 'Aldebaran', 4);
INSERT INTO public.planet VALUES (10, 'Barnard b', 0, false, 'terrestrial', 'Barnards Star', 5);
INSERT INTO public.planet VALUES (11, 'Barnard c', 0, false, 'terrestrial', 'Barnards Star', 5);
INSERT INTO public.planet VALUES (12, 'Barnard d', 0, false, 'terrestrial', 'Barnards Star', 5);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Antares', 'Antares is the brightest star in the constellation of Scorpius', 'red supergiant', 15, 'Milky Way', 1);
INSERT INTO public.star VALUES (2, 'Canopus', 'Canopus is the brightest star in the southern constellation of Carina and the second-brightest star in the night sky.', 'bright giant', 24, 'Milky Way', 1);
INSERT INTO public.star VALUES (4, 'Aldebaran', 'Aldebaran is a star in the zodiac constellation of Taurus.', 'red giant', 6, 'Milky Way', 1);
INSERT INTO public.star VALUES (6, 'Vega', 'Vega is the brightest star in the northern constellation of Lyra.', 'dwarf star', 700, 'Milky Way', 1);
INSERT INTO public.star VALUES (3, 'Sun', 'The distance between the Sun and the Earth was used to define a unit of length called the astronomical unit', 'yellow dwarf', 4600, 'Milky Way', 1);
INSERT INTO public.star VALUES (5, 'Barnards Star', 'Barnards Star is a small red dwarf star in the constellation of Ophiuchus.', 'red dwarf', 10000, 'Milky Way', 1);


--
-- Name: black_holes_black_hole_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.black_holes_black_hole_id_seq', 1, false);


--
-- Name: galaxy_celestial_body_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_celestial_body_id_seq', 1, false);


--
-- Name: moon_celestial_body_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_celestial_body_id_seq', 1, false);


--
-- Name: planet_celestial_body_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_celestial_body_id_seq', 1, false);


--
-- Name: star_celestial_body_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_celestial_body_id_seq', 1, true);


--
-- Name: black_holes black_holes_black_hole_id_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.black_holes
    ADD CONSTRAINT black_holes_black_hole_id_name_key UNIQUE (black_holes_id, name);


--
-- Name: black_holes black_holes_black_holes_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.black_holes
    ADD CONSTRAINT black_holes_black_holes_id_key UNIQUE (black_holes_id);


--
-- Name: black_holes black_holes_black_holes_id_key1; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.black_holes
    ADD CONSTRAINT black_holes_black_holes_id_key1 UNIQUE (black_holes_id);


--
-- Name: black_holes black_holes_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.black_holes
    ADD CONSTRAINT black_holes_name_key UNIQUE (name);


--
-- Name: black_holes black_holes_name_key1; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.black_holes
    ADD CONSTRAINT black_holes_name_key1 UNIQUE (name);


--
-- Name: black_holes black_holes_name_key2; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.black_holes
    ADD CONSTRAINT black_holes_name_key2 UNIQUE (name);


--
-- Name: black_holes black_holes_name_key3; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.black_holes
    ADD CONSTRAINT black_holes_name_key3 UNIQUE (name);


--
-- Name: black_holes black_holes_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.black_holes
    ADD CONSTRAINT black_holes_pkey PRIMARY KEY (black_holes_id);


--
-- Name: galaxy galaxy_galaxy_id_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_galaxy_id_name_key UNIQUE (galaxy_id, name);


--
-- Name: galaxy galaxy_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name_key UNIQUE (name);


--
-- Name: galaxy galaxy_name_key1; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name_key1 UNIQUE (name);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_moon_id_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_moon_id_name_key UNIQUE (moon_id, name);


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
-- Name: planet planet_planet_id_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_planet_id_name_key UNIQUE (planet_id, name);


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
-- Name: star star_star_id_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_star_id_name_key UNIQUE (star_id, name);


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

