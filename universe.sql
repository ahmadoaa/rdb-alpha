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
-- Name: comet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.comet (
    comet_id integer NOT NULL,
    name character varying(50) NOT NULL,
    star_id integer,
    age numeric(14,2),
    description text,
    has_tail boolean,
    is_periodic boolean,
    orbital_period_years integer,
    nucleus_diameter_km integer
);


ALTER TABLE public.comet OWNER TO freecodecamp;

--
-- Name: comet_comet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.comet_comet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.comet_comet_id_seq OWNER TO freecodecamp;

--
-- Name: comet_comet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.comet_comet_id_seq OWNED BY public.comet.comet_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(50) NOT NULL,
    age numeric(14,2),
    has_blackhole boolean,
    is_active boolean,
    estimated_star_count integer,
    diameter_light_years integer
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
    name character varying(50) NOT NULL,
    planet_id integer,
    age numeric(14,2),
    description text,
    is_tidally_locked boolean,
    has_atmosphere boolean,
    diameter_km integer,
    orbital_period_days integer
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
    star_id integer,
    age numeric(14,2),
    description text,
    has_atmosphere boolean,
    is_habitable boolean,
    diameter_km integer,
    moon_count integer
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
    galaxy_id integer,
    age numeric(14,2),
    description text,
    is_variable boolean,
    has_planetary_system boolean,
    surface_temperature_k integer,
    planet_count integer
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
-- Name: comet comet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.comet ALTER COLUMN comet_id SET DEFAULT nextval('public.comet_comet_id_seq'::regclass);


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
-- Data for Name: comet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.comet VALUES (1, 'Helios Comet', 1, 4.20, 'Periodic comet traveling through the outer Solar System.', true, true, 76, 15);
INSERT INTO public.comet VALUES (2, 'Centauri Wanderer', 2, 4.60, 'Ice-rich comet with a highly elliptical orbit.', true, false, 1250, 22);
INSERT INTO public.comet VALUES (3, 'Sirius Ghost', 3, 0.18, 'Bright comet reflecting the intense light of Sirius A.', true, true, 42, 9);
INSERT INTO public.comet VALUES (4, 'Betel Flame', 4, 7.50, 'Ancient comet with a reddish dusty tail.', true, false, 3400, 31);
INSERT INTO public.comet VALUES (5, 'Vega Frost', 6, 0.35, 'Small frozen comet originating from the outer reaches of the Vega system.', true, true, 95, 12);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 13.61, true, false, 200000000, 105700);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 10.01, true, false, 1000000000, 220000);
INSERT INTO public.galaxy VALUES (3, 'Messier 87', 13.24, true, true, 1000000000, 240000);
INSERT INTO public.galaxy VALUES (4, 'Triangulum', 12.00, true, false, 40000000, 60000);
INSERT INTO public.galaxy VALUES (5, 'Whirlpool', 8.50, true, true, 100000000, 76000);
INSERT INTO public.galaxy VALUES (6, 'Sombrero', 13.00, true, false, 800000000, 49000);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Luna', 2, 4.50, 'Natural satellite of Earth.', true, false, 3474, 27);
INSERT INTO public.moon VALUES (2, 'Nerea', 3, 4.70, 'Rocky moon orbiting Proxima b.', true, false, 2100, 14);
INSERT INTO public.moon VALUES (3, 'Aster', 3, 4.60, 'Small cratered moon.', true, false, 1200, 9);
INSERT INTO public.moon VALUES (4, 'Cryon', 4, 4.70, 'Icy moon in a distant orbit.', true, false, 2800, 42);
INSERT INTO public.moon VALUES (5, 'Vortex', 4, 4.50, 'Frozen moon with deep valleys.', false, false, 1800, 31);
INSERT INTO public.moon VALUES (6, 'Titanis', 5, 0.20, 'Large atmospheric moon.', true, true, 6100, 18);
INSERT INTO public.moon VALUES (7, 'Helios', 5, 0.20, 'Volcanically active moon.', true, false, 2900, 8);
INSERT INTO public.moon VALUES (8, 'Nimbus', 5, 0.19, 'Cloud-covered moon.', true, true, 3500, 25);
INSERT INTO public.moon VALUES (9, 'Argon', 6, 0.19, 'Dense rocky satellite.', true, false, 1700, 11);
INSERT INTO public.moon VALUES (10, 'Ember', 8, 7.70, 'Moon glowing from tidal heating.', true, false, 4200, 15);
INSERT INTO public.moon VALUES (11, 'Crimson', 8, 7.80, 'Red-hued moon.', true, true, 3800, 22);
INSERT INTO public.moon VALUES (12, 'Nova', 8, 7.80, 'Outer irregular moon.', false, false, 1500, 47);
INSERT INTO public.moon VALUES (13, 'Echo', 8, 7.60, 'Moon with extensive canyon systems.', true, false, 2400, 29);
INSERT INTO public.moon VALUES (14, 'Gaia Minor', 9, 7.40, 'Potentially habitable moon.', true, true, 3100, 12);
INSERT INTO public.moon VALUES (15, 'Frost', 10, 7.40, 'Icy moon with bright surface.', true, false, 2200, 21);
INSERT INTO public.moon VALUES (16, 'Drift', 10, 7.50, 'Captured asteroid moon.', false, false, 700, 55);
INSERT INTO public.moon VALUES (17, 'Dune', 11, 0.39, 'Dust-covered desert moon.', true, false, 2600, 17);
INSERT INTO public.moon VALUES (18, 'Oasis', 11, 0.39, 'Moon with traces of surface ice.', true, true, 3400, 24);
INSERT INTO public.moon VALUES (19, 'Pelagia', 12, 0.39, 'Oceanic moon with thick atmosphere.', true, true, 4900, 13);
INSERT INTO public.moon VALUES (20, 'Coral', 12, 0.38, 'Colorful moon rich in minerals.', true, true, 2800, 19);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 1, 4.50, 'Small rocky planet closest to its star.', false, false, 4879, 0);
INSERT INTO public.planet VALUES (2, 'Earth', 1, 4.54, 'Terrestrial planet known to support life.', true, true, 12742, 1);
INSERT INTO public.planet VALUES (3, 'Proxima b', 2, 4.80, 'Potentially rocky exoplanet in the habitable zone.', true, true, 11400, 0);
INSERT INTO public.planet VALUES (4, 'Proxima c', 2, 4.80, 'Cold outer exoplanet orbiting Proxima Centauri.', false, false, 17000, 2);
INSERT INTO public.planet VALUES (5, 'Sirius Prime', 3, 0.20, 'Large gas giant with colorful cloud bands.', true, false, 95000, 18);
INSERT INTO public.planet VALUES (6, 'Sirius II', 3, 0.20, 'Rocky inner world with a thin atmosphere.', true, false, 9800, 0);
INSERT INTO public.planet VALUES (7, 'Betel-Alpha', 4, 7.90, 'Scorched rocky planet orbiting close to Betelgeuse.', false, false, 8600, 0);
INSERT INTO public.planet VALUES (8, 'Betel-Beta', 4, 7.80, 'Massive gas giant illuminated by red stellar light.', true, false, 120000, 37);
INSERT INTO public.planet VALUES (9, 'TRAPPIST-1e', 5, 7.50, 'Earth-sized planet within the habitable zone.', true, true, 11600, 1);
INSERT INTO public.planet VALUES (10, 'TRAPPIST-1f', 5, 7.50, 'Cool exoplanet with a potentially dense atmosphere.', true, false, 10400, 2);
INSERT INTO public.planet VALUES (11, 'Vega I', 6, 0.40, 'Warm terrestrial world with extensive deserts.', true, false, 13500, 3);
INSERT INTO public.planet VALUES (12, 'Vega II', 6, 0.40, 'Large ocean-covered planet.', true, true, 16000, 4);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 1, 4.60, 'G-type main-sequence star at the center of the Solar System.', false, true, 5778, 8);
INSERT INTO public.star VALUES (2, 'Proxima Centauri', 2, 4.85, 'Red dwarf and the closest known star to the Sun.', true, true, 3042, 1);
INSERT INTO public.star VALUES (3, 'Sirius A', 3, 0.24, 'Bright white main-sequence star.', false, false, 9940, 0);
INSERT INTO public.star VALUES (4, 'Betelgeuse', 4, 8.00, 'Large red supergiant star.', true, false, 3500, 0);
INSERT INTO public.star VALUES (5, 'TRAPPIST-1', 5, 7.60, 'Ultra-cool red dwarf with seven known planets.', true, true, 2559, 7);
INSERT INTO public.star VALUES (6, 'Vega', 6, 0.46, 'One of the brightest stars visible from Earth.', false, true, 9602, 2);


--
-- Name: comet_comet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.comet_comet_id_seq', 5, true);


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
-- Name: comet comet_name_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.comet
    ADD CONSTRAINT comet_name_unique UNIQUE (name);


--
-- Name: comet comet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.comet
    ADD CONSTRAINT comet_pkey PRIMARY KEY (comet_id);


--
-- Name: galaxy galaxy_name_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name_unique UNIQUE (name);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_name_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_name_unique UNIQUE (name);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_name_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_name_unique UNIQUE (name);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: star star_name_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_name_unique UNIQUE (name);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: comet comet_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.comet
    ADD CONSTRAINT comet_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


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

