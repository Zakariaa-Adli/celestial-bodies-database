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
-- Name: asteroid; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.asteroid (
    asteroid_id integer NOT NULL,
    name character varying(100) NOT NULL,
    diameter_km integer NOT NULL,
    potentially_hazardous boolean DEFAULT false NOT NULL
);


ALTER TABLE public.asteroid OWNER TO freecodecamp;

--
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.asteroid_asteroid_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.asteroid_asteroid_id_seq OWNER TO freecodecamp;

--
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.asteroid_asteroid_id_seq OWNED BY public.asteroid.asteroid_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(100) NOT NULL,
    description text,
    galaxy_type character varying(50),
    age_in_millions_of_years integer NOT NULL,
    distance_from_earth numeric(12,2),
    has_life boolean DEFAULT false NOT NULL,
    is_visible boolean DEFAULT true NOT NULL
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
    name character varying(100) NOT NULL,
    planet_id integer NOT NULL,
    orbital_period_days integer NOT NULL,
    radius_km numeric(10,2),
    description text,
    is_spherical boolean DEFAULT true NOT NULL,
    has_atmosphere boolean DEFAULT false NOT NULL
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
    name character varying(100) NOT NULL,
    star_id integer NOT NULL,
    planet_type character varying(50) NOT NULL,
    orbital_period_days integer NOT NULL,
    mass_earth numeric(10,3),
    description text,
    has_life boolean DEFAULT false NOT NULL,
    has_rings boolean DEFAULT false NOT NULL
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
    name character varying(100) NOT NULL,
    galaxy_id integer NOT NULL,
    age_in_millions_of_years integer NOT NULL,
    mass_solar numeric(10,3),
    notes text,
    is_main_sequence boolean DEFAULT true NOT NULL,
    has_planets boolean DEFAULT true NOT NULL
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
-- Name: asteroid asteroid_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid ALTER COLUMN asteroid_id SET DEFAULT nextval('public.asteroid_asteroid_id_seq'::regclass);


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
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: asteroid; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.asteroid VALUES (1, 'Ceres', 940, false);
INSERT INTO public.asteroid VALUES (2, 'Vesta', 525, false);
INSERT INTO public.asteroid VALUES (3, 'Apophis', 1, true);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Home barred spiral galaxy', 'Spiral', 13600, 0.00, true, true);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'Nearest major spiral neighbor', 'Spiral', 10000, 2537000.00, false, true);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'Smaller spiral galaxy in Local Group', 'Spiral', 12000, 2730000.00, false, true);
INSERT INTO public.galaxy VALUES (4, 'Whirlpool', 'Interacting grand-design spiral', 'Spiral', 400, 23000000.00, false, false);
INSERT INTO public.galaxy VALUES (5, 'Sombrero', 'Bright galaxy with prominent dust lane', 'Lenticular', 13250, 29350000.00, false, false);
INSERT INTO public.galaxy VALUES (6, 'Messier 87', 'Supergiant elliptical galaxy with active core', 'Elliptical', 13240, 53490000.00, false, false);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 3, 27, 1737.40, 'Earth natural satellite', true, false);
INSERT INTO public.moon VALUES (2, 'Phobos', 4, 1, 11.27, 'Inner irregular moon of Mars', false, false);
INSERT INTO public.moon VALUES (3, 'Deimos', 4, 1, 6.20, 'Outer small moon of Mars', false, false);
INSERT INTO public.moon VALUES (4, 'Io', 5, 2, 1821.60, 'Volcanically active Galilean moon', true, true);
INSERT INTO public.moon VALUES (5, 'Europa', 5, 4, 1560.80, 'Subsurface ocean beneath icy crust', true, true);
INSERT INTO public.moon VALUES (6, 'Ganymede', 5, 7, 2634.10, 'Largest moon in the Solar System', true, true);
INSERT INTO public.moon VALUES (7, 'Callisto', 5, 17, 2410.30, 'Heavily cratered outer Galilean moon', true, true);
INSERT INTO public.moon VALUES (8, 'Amalthea', 5, 1, 83.50, 'Inner irregular moon of Jupiter', false, false);
INSERT INTO public.moon VALUES (9, 'Himalia', 5, 250, 67.00, 'Largest prograde irregular moon of Jupiter', false, false);
INSERT INTO public.moon VALUES (10, 'Titan', 6, 16, 2574.70, 'Dense nitrogen atmosphere and liquid lakes', true, true);
INSERT INTO public.moon VALUES (11, 'Enceladus', 6, 1, 252.10, 'Cryovolcanic plumes from south pole', true, true);
INSERT INTO public.moon VALUES (12, 'Mimas', 6, 1, 198.20, 'Prominent Herschel crater', true, false);
INSERT INTO public.moon VALUES (13, 'Rhea', 6, 5, 763.80, 'Second-largest moon of Saturn', true, false);
INSERT INTO public.moon VALUES (14, 'Iapetus', 6, 79, 734.50, 'Two-tone coloration', true, false);
INSERT INTO public.moon VALUES (15, 'Dione', 6, 3, 561.40, 'Icy cliffs and craters', true, false);
INSERT INTO public.moon VALUES (16, 'Tethys', 6, 2, 531.10, 'Odysseus crater and Ithaca Chasma', true, false);
INSERT INTO public.moon VALUES (17, 'Titania', 7, 9, 788.40, 'Largest moon of Uranus', true, false);
INSERT INTO public.moon VALUES (18, 'Oberon', 7, 13, 761.40, 'Outermost major moon of Uranus', true, false);
INSERT INTO public.moon VALUES (19, 'Miranda', 7, 1, 235.80, 'Extreme canyons and varied terrain', true, false);
INSERT INTO public.moon VALUES (20, 'Triton', 8, 6, 1353.40, 'Retrograde orbit around Neptune', true, true);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 1, 'Terrestrial', 88, 0.055, 'Smallest inner rocky planet', false, false);
INSERT INTO public.planet VALUES (2, 'Venus', 1, 'Terrestrial', 225, 0.815, 'Dense CO2 atmosphere and high surface heat', false, false);
INSERT INTO public.planet VALUES (3, 'Earth', 1, 'Terrestrial', 365, 1.000, 'Liquid water oceans and biosphere', true, false);
INSERT INTO public.planet VALUES (4, 'Mars', 1, 'Terrestrial', 687, 0.107, 'Cold desert world with polar ice', false, false);
INSERT INTO public.planet VALUES (5, 'Jupiter', 1, 'Gas Giant', 4333, 317.800, 'Largest planet in the Solar System', false, true);
INSERT INTO public.planet VALUES (6, 'Saturn', 1, 'Gas Giant', 10759, 95.159, 'Known for extensive icy ring system', false, true);
INSERT INTO public.planet VALUES (7, 'Uranus', 1, 'Ice Giant', 30688, 14.536, 'Rotates on a steep axial tilt', false, true);
INSERT INTO public.planet VALUES (8, 'Neptune', 1, 'Ice Giant', 60195, 17.147, 'Supersonic winds in outer system', false, true);
INSERT INTO public.planet VALUES (9, 'Proxima b', 2, 'Exoplanet', 11, 1.070, 'Orbiting in habitable zone of Proxima Centauri', false, false);
INSERT INTO public.planet VALUES (10, 'Proxima c', 2, 'Super-Earth', 1928, 7.000, 'Distant candidate companion planet', false, false);
INSERT INTO public.planet VALUES (11, 'Vega b', 4, 'Gas Giant', 2, 21.900, 'Close-orbiting exoplanet candidate', false, false);
INSERT INTO public.planet VALUES (12, 'Vega c', 4, 'Ice Giant', 14, 6.400, 'Outer companion around Vega', false, false);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 1, 4600, 1.000, 'G-type main-sequence star', true, true);
INSERT INTO public.star VALUES (2, 'Proxima Centauri', 1, 4500, 0.122, 'Red dwarf closest to the Sun', true, true);
INSERT INTO public.star VALUES (3, 'Sirius', 1, 242, 2.063, 'Brightest star in night sky', true, false);
INSERT INTO public.star VALUES (4, 'Vega', 1, 455, 2.135, 'Bright star in Lyra', true, true);
INSERT INTO public.star VALUES (5, 'Alpheratz', 2, 60, 3.800, 'Brightest star in Andromeda', true, false);
INSERT INTO public.star VALUES (6, 'Mirach', 2, 1200, 3.500, 'Red giant in Andromeda', false, false);


--
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.asteroid_asteroid_id_seq', 3, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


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
-- Name: asteroid asteroid_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid
    ADD CONSTRAINT asteroid_name_key UNIQUE (name);


--
-- Name: asteroid asteroid_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid
    ADD CONSTRAINT asteroid_pkey PRIMARY KEY (asteroid_id);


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

