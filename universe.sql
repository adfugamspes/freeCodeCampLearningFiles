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
-- Name: description; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.description (
    description_id integer NOT NULL,
    name character varying(40) NOT NULL,
    science_description text NOT NULL,
    media_description text,
    galaxy_id integer,
    type character varying(40)
);


ALTER TABLE public.description OWNER TO freecodecamp;

--
-- Name: description_description_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.description_description_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.description_description_id_seq OWNER TO freecodecamp;

--
-- Name: description_description_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.description_description_id_seq OWNED BY public.description.description_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(40),
    distance_in_light_years bigint NOT NULL,
    age_in_billion_years integer NOT NULL,
    shape character varying(40)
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
    name character varying(40),
    has_atmosphere boolean NOT NULL,
    internal_structure text,
    planet_id integer NOT NULL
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
    name character varying(40),
    has_life boolean NOT NULL,
    number_of_moons integer NOT NULL,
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
    name character varying(40),
    mass_in_solar_masses numeric(10,2) NOT NULL,
    temperature_in_kelvin numeric(10,2),
    spectral_type character varying(40),
    galaxy_id integer NOT NULL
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
-- Name: description description_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.description ALTER COLUMN description_id SET DEFAULT nextval('public.description_description_id_seq'::regclass);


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
-- Data for Name: description; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.description VALUES (1, 'Triangulum Galaxy', 'Spiral galaxy located 3 million light-years away with active star-forming regions and well-defined spiral arms.', 'A beautiful spiral galaxy glowing with clusters of young blue stars and clouds of cosmic dust.', 2, 'galaxy');
INSERT INTO public.description VALUES (2, 'Triangulum Yellow Star', 'G-type main-sequence star with a mass of 1.1 solar masses and a surface temperature of 5800 K.', 'A stable yellow star shining steadily at the center of its planetary system.', 2, 'star');
INSERT INTO public.description VALUES (3, 'Aurelia', 'Rocky terrestrial planet with moderate gravity and potential biosignatures detected in its atmosphere.', 'A vibrant blue-green world orbiting its yellow sun, possibly harboring life.', 2, 'planet');
INSERT INTO public.description VALUES (4, 'Lunara I', 'Natural satellite composed mainly of silicate rock with no significant atmosphere.', 'A quiet gray moon with cratered landscapes reflecting its planet’s light.', 2, 'moon');


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Andromeda Galaxy', 2537000, 10, 'Spiral');
INSERT INTO public.galaxy VALUES (2, 'Triangulum Galaxy', 3000000, 8, 'Spiral');
INSERT INTO public.galaxy VALUES (3, 'Messier 87', 53000000, 13, 'Elliptical');
INSERT INTO public.galaxy VALUES (4, 'Large Magellanic Cloud', 163000, 14, 'Irregular');
INSERT INTO public.galaxy VALUES (5, 'Whirlpool Galaxy', 23000000, 10, 'Spiral');
INSERT INTO public.galaxy VALUES (6, 'Centaurus A', 13000000, 11, 'Lenticular');


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (10001, 'Lunara I', false, 'rocky core', 1001);
INSERT INTO public.moon VALUES (10002, 'Lunara II', false, 'rocky core', 1001);
INSERT INTO public.moon VALUES (10003, 'Cryon Minor A', false, 'icy crust', 1002);
INSERT INTO public.moon VALUES (10004, 'Cryon Minor B', true, 'rocky core with ice shell', 1002);
INSERT INTO public.moon VALUES (10005, 'Cryon Minor C', false, 'metallic core', 1002);
INSERT INTO public.moon VALUES (10006, 'Helios Rock', false, 'rocky core', 1003);
INSERT INTO public.moon VALUES (10007, 'Vortex Alpha', true, 'subsurface ocean', 1004);
INSERT INTO public.moon VALUES (10008, 'Vortex Beta', false, 'icy mantle', 1004);
INSERT INTO public.moon VALUES (10009, 'Vortex Gamma', false, 'rocky mantle', 1004);
INSERT INTO public.moon VALUES (10010, 'Eldoria Moon', true, 'rocky core', 1005);
INSERT INTO public.moon VALUES (10011, 'Orbis Satellite 1', false, 'icy crust', 1007);
INSERT INTO public.moon VALUES (10012, 'Orbis Satellite 2', false, 'rocky mantle', 1007);
INSERT INTO public.moon VALUES (10013, 'Orbis Satellite 3', false, 'metallic core', 1007);
INSERT INTO public.moon VALUES (10014, 'Kael I', false, 'rocky core', 1008);
INSERT INTO public.moon VALUES (10015, 'Kael II', false, 'icy mantle', 1008);
INSERT INTO public.moon VALUES (10016, 'Talros Minor A', false, 'rocky core', 1010);
INSERT INTO public.moon VALUES (10017, 'Talros Minor B', true, 'subsurface ocean', 1010);
INSERT INTO public.moon VALUES (10018, 'Gaia Nova I', true, 'rocky core', 1011);
INSERT INTO public.moon VALUES (10019, 'Gaia Nova II', false, 'icy crust', 1011);
INSERT INTO public.moon VALUES (10020, 'Hyperion Minor I', false, 'rocky mantle', 1012);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1001, 'Aurelia', true, 2, 100);
INSERT INTO public.planet VALUES (1002, 'Cryon', false, 5, 100);
INSERT INTO public.planet VALUES (1003, 'Helios Minor', false, 1, 101);
INSERT INTO public.planet VALUES (1004, 'Vortex Prime', false, 12, 101);
INSERT INTO public.planet VALUES (1005, 'Eldoria', true, 1, 102);
INSERT INTO public.planet VALUES (1006, 'Zenthara', false, 0, 102);
INSERT INTO public.planet VALUES (1007, 'Orbis IX', false, 8, 103);
INSERT INTO public.planet VALUES (1008, 'Kael', false, 3, 103);
INSERT INTO public.planet VALUES (1009, 'Nyx', false, 0, 104);
INSERT INTO public.planet VALUES (1010, 'Talros', false, 4, 104);
INSERT INTO public.planet VALUES (1011, 'Gaia Nova', true, 2, 105);
INSERT INTO public.planet VALUES (1012, 'Hyperion Minor', false, 6, 105);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (100, 'Alpha Trianguli', 1.50, 7500.00, 'A', 2);
INSERT INTO public.star VALUES (101, 'M87 Stellar Core A', 6.80, 20000.00, 'B', 3);
INSERT INTO public.star VALUES (102, 'LMC Red Giant 1', 0.90, 3500.00, 'M', 4);
INSERT INTO public.star VALUES (103, 'Whirlpool Blue Star', 12.30, 30000.00, 'O', 5);
INSERT INTO public.star VALUES (104, 'Centaurus A Dwarf', 0.60, 4200.00, 'K', 6);
INSERT INTO public.star VALUES (105, 'Triangulum Yellow Star', 1.10, 5800.00, 'G', 2);


--
-- Name: description_description_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.description_description_id_seq', 1, false);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 1, false);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 1, false);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 1, false);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 1, false);


--
-- Name: description description_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.description
    ADD CONSTRAINT description_name_key UNIQUE (name);


--
-- Name: description description_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.description
    ADD CONSTRAINT description_pkey PRIMARY KEY (description_id);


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
-- Name: description description_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.description
    ADD CONSTRAINT description_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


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

