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
    name character varying(25),
    number_of_stars_in_billions integer NOT NULL,
    distance_in_kly numeric(6,2),
    is_dwarf boolean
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
    surface_gravity_in_mps2 numeric(5,3),
    geologically_active boolean,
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
-- Name: name_origins; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.name_origins (
    name character varying(25) NOT NULL,
    origin text,
    category character varying(10),
    name_origins_id integer NOT NULL
);


ALTER TABLE public.name_origins OWNER TO freecodecamp;

--
-- Name: name_origins_name_origin_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.name_origins_name_origin_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.name_origins_name_origin_id_seq OWNER TO freecodecamp;

--
-- Name: name_origins_name_origin_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.name_origins_name_origin_id_seq OWNED BY public.name_origins.name_origins_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(20) NOT NULL,
    temperature_in_k integer,
    mass_in_earth_masses numeric(5,2),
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
    name character varying(20),
    constellation text NOT NULL,
    spectral_type character varying(10),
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
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: name_origins name_origins_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.name_origins ALTER COLUMN name_origins_id SET DEFAULT nextval('public.name_origins_name_origin_id_seq'::regclass);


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

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 400, 26.99, false);
INSERT INTO public.galaxy VALUES (2, 'Large Magellanic Cloud', 20, 49.97, true);
INSERT INTO public.galaxy VALUES (3, 'Andromeda', 1000, 2500.00, false);
INSERT INTO public.galaxy VALUES (4, 'Small Magellanic Cloud', 3, 203.70, true);
INSERT INTO public.galaxy VALUES (5, 'Triangulum', 40, 3200.00, false);
INSERT INTO public.galaxy VALUES (6, 'Canis Major Overdensity', 1, 25.00, true);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 1.622, false, 3);
INSERT INTO public.moon VALUES (2, 'Ganymede', 1.428, false, 5);
INSERT INTO public.moon VALUES (3, 'Callisto', 1.235, false, 5);
INSERT INTO public.moon VALUES (4, 'Io', 1.796, true, 5);
INSERT INTO public.moon VALUES (5, 'Europa', 1.314, true, 5);
INSERT INTO public.moon VALUES (6, 'Titan', 1.352, false, 6);
INSERT INTO public.moon VALUES (7, 'Rhea', 0.260, false, 6);
INSERT INTO public.moon VALUES (8, 'Iapetus', 0.223, false, 6);
INSERT INTO public.moon VALUES (9, 'Dione', 0.212, false, 6);
INSERT INTO public.moon VALUES (10, 'Tethys', 0.146, false, 6);
INSERT INTO public.moon VALUES (11, 'Enceladus', 0.113, true, 6);
INSERT INTO public.moon VALUES (12, 'Mimas', 0.064, false, 6);
INSERT INTO public.moon VALUES (13, 'Titania', 0.371, false, 7);
INSERT INTO public.moon VALUES (14, 'Oberon', 0.358, false, 7);
INSERT INTO public.moon VALUES (15, 'Umbriel', 0.195, false, 7);
INSERT INTO public.moon VALUES (16, 'Ariel', 0.246, false, 7);
INSERT INTO public.moon VALUES (17, 'Miranda', 0.076, false, 7);
INSERT INTO public.moon VALUES (18, 'Triton', 0.779, true, 8);
INSERT INTO public.moon VALUES (19, 'Hyperion', 0.021, false, 6);
INSERT INTO public.moon VALUES (20, 'Larissa', 0.054, false, 8);


--
-- Data for Name: name_origins; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.name_origins VALUES ('Larissa', 'Greek', 'moon', 1);
INSERT INTO public.name_origins VALUES ('Hyperion', 'Greek', 'moon', 2);
INSERT INTO public.name_origins VALUES ('Triton', 'Greek', 'moon', 3);
INSERT INTO public.name_origins VALUES ('Miranda', 'Shakespeare', 'moon', 4);
INSERT INTO public.name_origins VALUES ('Ariel', 'Shakespeare', 'moon', 5);
INSERT INTO public.name_origins VALUES ('Umbriel', 'Alexander Pope', 'moon', 6);
INSERT INTO public.name_origins VALUES ('Oberon', 'Shakespeare', 'moon', 7);
INSERT INTO public.name_origins VALUES ('Titania', 'Shakespeare', 'moon', 8);
INSERT INTO public.name_origins VALUES ('Mimas', 'Greek', 'moon', 9);
INSERT INTO public.name_origins VALUES ('Enceladus', 'Greek', 'moon', 10);
INSERT INTO public.name_origins VALUES ('Tethys', 'Greek', 'moon', 11);
INSERT INTO public.name_origins VALUES ('Dione', 'Greek', 'moon', 12);
INSERT INTO public.name_origins VALUES ('Iapetus', 'Greek', 'moon', 13);
INSERT INTO public.name_origins VALUES ('Rhea', 'Greek', 'moon', 14);
INSERT INTO public.name_origins VALUES ('Titan', 'Greek', 'moon', 15);
INSERT INTO public.name_origins VALUES ('Europa', 'Greek', 'moon', 16);
INSERT INTO public.name_origins VALUES ('Io', 'Greek', 'moon', 17);
INSERT INTO public.name_origins VALUES ('Callisto', 'Greek', 'moon', 18);
INSERT INTO public.name_origins VALUES ('Ganymede', 'Greek', 'moon', 19);
INSERT INTO public.name_origins VALUES ('Moon', 'Old English', 'moon', 20);
INSERT INTO public.name_origins VALUES ('Mercury', 'Roman', 'planet', 21);
INSERT INTO public.name_origins VALUES ('Venus', 'Roman', 'planet', 22);
INSERT INTO public.name_origins VALUES ('Earth', 'Old English', 'planet', 23);
INSERT INTO public.name_origins VALUES ('Mars', 'Roman', 'planet', 24);
INSERT INTO public.name_origins VALUES ('Jupiter', 'Roman', 'planet', 25);
INSERT INTO public.name_origins VALUES ('Saturn', 'Roman', 'planet', 26);
INSERT INTO public.name_origins VALUES ('Uranus', 'Roman', 'planet', 27);
INSERT INTO public.name_origins VALUES ('Neptune', 'Roman', 'planet', 28);
INSERT INTO public.name_origins VALUES ('Proxima Centauri b', 'Latin, Greek', 'planet', 29);
INSERT INTO public.name_origins VALUES ('Proxima Centauri d', 'Latin, Greek', 'planet', 30);
INSERT INTO public.name_origins VALUES ('Kepler-11b', 'Johannes Kepler', 'planet', 31);
INSERT INTO public.name_origins VALUES ('Gliese 581b', 'Wilhelm Gliese, catalogue', 'planet', 32);
INSERT INTO public.name_origins VALUES ('Sun', 'Old English', 'star', 33);
INSERT INTO public.name_origins VALUES ('Betelgeuse', 'Arabic', 'star', 34);
INSERT INTO public.name_origins VALUES ('Cygnus OB2 #12', 'Latinized Greek', 'star', 35);
INSERT INTO public.name_origins VALUES ('Sirius', 'Greek', 'star', 36);
INSERT INTO public.name_origins VALUES ('Proxima Centauri', 'Latin, Greek', 'star', 37);
INSERT INTO public.name_origins VALUES ('AE Andromedae', 'Greek', 'star', 38);
INSERT INTO public.name_origins VALUES ('Nu2 Canis Majoris', 'Greek', 'star', 39);
INSERT INTO public.name_origins VALUES ('Kepler-11', 'Johannes Kepler', 'star', 40);
INSERT INTO public.name_origins VALUES ('Gliese 581', 'Wilhelm Gliese, catalogue', 'star', 41);
INSERT INTO public.name_origins VALUES ('Milky Way', 'Greek', 'galaxy', 42);
INSERT INTO public.name_origins VALUES ('Large Magellanic Cloud', 'Ferdinand Magellan', 'galaxy', 43);
INSERT INTO public.name_origins VALUES ('Andromeda', 'Greek', 'galaxy', 44);
INSERT INTO public.name_origins VALUES ('Small Magellanic Cloud', 'Ferdinand Magellan', 'galaxy', 45);
INSERT INTO public.name_origins VALUES ('Triangulum', 'Latin', 'galaxy', 46);
INSERT INTO public.name_origins VALUES ('Canis Major Overdensity', 'Greek', 'galaxy', 47);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 437, 0.06, 1);
INSERT INTO public.planet VALUES (2, 'Venus', 232, 0.82, 1);
INSERT INTO public.planet VALUES (3, 'Earth', 255, 1.00, 1);
INSERT INTO public.planet VALUES (4, 'Mars', 209, 0.12, 1);
INSERT INTO public.planet VALUES (5, 'Jupiter', 88, 317.80, 1);
INSERT INTO public.planet VALUES (6, 'Saturn', 97, 95.16, 1);
INSERT INTO public.planet VALUES (7, 'Uranus', 53, 14.54, 1);
INSERT INTO public.planet VALUES (8, 'Neptune', 55, 17.15, 1);
INSERT INTO public.planet VALUES (9, 'Proxima Centauri b', 234, 1.06, 5);
INSERT INTO public.planet VALUES (10, 'Proxima Centauri d', 360, 0.26, 5);
INSERT INTO public.planet VALUES (11, 'Kepler-11b', 900, 2.78, 8);
INSERT INTO public.planet VALUES (12, 'Gliese 581b', 271, 6.81, 9);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 'N/A', 'G2V', 1);
INSERT INTO public.star VALUES (2, 'Betelgeuse', 'Orion', 'M1', 1);
INSERT INTO public.star VALUES (3, 'Cygnus OB2 #12', 'Cygnus', 'B3', 1);
INSERT INTO public.star VALUES (4, 'Sirius', 'Canis Major', 'A0', 1);
INSERT INTO public.star VALUES (5, 'Proxima Centauri', 'Centaurus', 'M5', 1);
INSERT INTO public.star VALUES (6, 'AE Andromedae', 'Andromeda', 'LBV', 3);
INSERT INTO public.star VALUES (7, 'Nu2 Canis Majoris', 'Canis Major', 'K1', 1);
INSERT INTO public.star VALUES (8, 'Kepler-11', 'Cygnus', 'G6V', 1);
INSERT INTO public.star VALUES (9, 'Gliese 581', 'Libra', 'M3V', 1);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- Name: name_origins_name_origin_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.name_origins_name_origin_id_seq', 47, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 9, true);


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
-- Name: name_origins name_origins_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.name_origins
    ADD CONSTRAINT name_origins_name_key UNIQUE (name);


--
-- Name: name_origins name_origins_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.name_origins
    ADD CONSTRAINT name_origins_pkey PRIMARY KEY (name_origins_id);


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

