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
    distance_from_earth_in_m integer,
    diameter integer,
    age_in_b numeric(10,1),
    type text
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
-- Name: junction; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.junction (
    junction_id integer NOT NULL,
    name character varying(50) NOT NULL,
    check_id integer
);


ALTER TABLE public.junction OWNER TO freecodecamp;

--
-- Name: junction_light_year_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.junction_light_year_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.junction_light_year_seq OWNER TO freecodecamp;

--
-- Name: junction_light_year_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.junction_light_year_seq OWNED BY public.junction.junction_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(50) NOT NULL,
    distance_from_earth_in_m integer,
    diameter integer,
    age_in_b numeric(10,1),
    has_life boolean,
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
    distance_from_earth_in_m integer,
    diameter integer,
    age_in_b numeric(10,1),
    has_life boolean,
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
    distance_from_earth_in_m integer,
    diameter integer,
    age_in_b numeric(10,1),
    star_type text,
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
-- Name: junction junction_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.junction ALTER COLUMN junction_id SET DEFAULT nextval('public.junction_light_year_seq'::regclass);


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

INSERT INTO public.galaxy VALUES (1, 'Vesperis Core', 4200, 150000, 11.8, 'Elliptical');
INSERT INTO public.galaxy VALUES (2, 'Aethelgard', 65, 120000, 13.2, 'Spiral');
INSERT INTO public.galaxy VALUES (3, 'Zenith-9', 12800, 45000, 1.1, 'Quasar Host');
INSERT INTO public.galaxy VALUES (4, 'Nyxos Void', 240, 15000, 9.4, 'Irregular Dwarf');
INSERT INTO public.galaxy VALUES (5, 'Thalassa Ring', 500, 100000, 10.5, 'Ring');
INSERT INTO public.galaxy VALUES (6, 'Kaelum Prime', 1600, 180000, 12.6, 'Lenticular');


--
-- Data for Name: junction; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.junction VALUES (1, 'Central Station Junction', 101);
INSERT INTO public.junction VALUES (2, 'North Crossing Junction', 102);
INSERT INTO public.junction VALUES (3, 'East Bypass Junction', 103);
INSERT INTO public.junction VALUES (4, 'South Interchange Junction', 104);
INSERT INTO public.junction VALUES (5, 'West Terminal Junction', 105);
INSERT INTO public.junction VALUES (6, 'Harbor View Junction', 106);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Phobos Prime', 4, 22, 4.5, false, 1);
INSERT INTO public.moon VALUES (2, 'Deimos Alpha', 4, 12, 4.5, false, 1);
INSERT INTO public.moon VALUES (3, 'Io Nexus', 36, 3643, 4.1, false, 2);
INSERT INTO public.moon VALUES (4, 'Europa Core', 36, 3121, 4.1, true, 2);
INSERT INTO public.moon VALUES (5, 'Ganymede Major', 25, 5268, 3.8, false, 3);
INSERT INTO public.moon VALUES (6, 'Callisto Void', 25, 4821, 3.8, false, 3);
INSERT INTO public.moon VALUES (7, 'Titan Abyss', 8, 5150, 4.6, true, 4);
INSERT INTO public.moon VALUES (8, 'Rhea Minor', 8, 1527, 4.6, false, 4);
INSERT INTO public.moon VALUES (9, 'Dione Seven', 550, 1122, 2.0, false, 5);
INSERT INTO public.moon VALUES (10, 'Tethys Cluster', 550, 1062, 2.0, false, 5);
INSERT INTO public.moon VALUES (11, 'Enceladus Ice', 860, 504, 1.2, true, 6);
INSERT INTO public.moon VALUES (12, 'Mimas Crater', 860, 396, 1.2, false, 6);
INSERT INTO public.moon VALUES (13, 'Hyperion Fragment', 4, 270, 4.3, false, 7);
INSERT INTO public.moon VALUES (14, 'Iapetus Ring', 36, 1470, 3.5, false, 8);
INSERT INTO public.moon VALUES (15, 'Oberon Prime', 25, 1523, 4.0, false, 9);
INSERT INTO public.moon VALUES (16, 'Titania Nova', 25, 1578, 4.0, false, 9);
INSERT INTO public.moon VALUES (17, 'Ariel Echo', 8, 1158, 2.2, false, 10);
INSERT INTO public.moon VALUES (18, 'Umbriel Shade', 8, 1169, 2.2, false, 10);
INSERT INTO public.moon VALUES (19, 'Triton Current', 550, 2706, 1.5, true, 11);
INSERT INTO public.moon VALUES (20, 'Nereid Orbit', 860, 340, 0.9, false, 12);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Xylos Prime', 4, 12742, 4.5, true, 1);
INSERT INTO public.planet VALUES (2, 'Zephyr Minor', 36, 6779, 4.1, false, 2);
INSERT INTO public.planet VALUES (3, 'Novus Alpha', 25, 4879, 3.8, false, 3);
INSERT INTO public.planet VALUES (4, 'Calypso V', 8, 142984, 4.6, false, 4);
INSERT INTO public.planet VALUES (5, 'Eos Nexus', 550, 120536, 2.0, true, 5);
INSERT INTO public.planet VALUES (6, 'Kronos Major', 860, 50724, 1.2, false, 6);
INSERT INTO public.planet VALUES (7, 'Avalon Core', 4, 12104, 4.3, true, 1);
INSERT INTO public.planet VALUES (8, 'Oryx-9', 36, 120536, 3.5, false, 2);
INSERT INTO public.planet VALUES (9, 'Thalassa Prime', 25, 13100, 4.0, true, 3);
INSERT INTO public.planet VALUES (10, 'Phobos Minor', 8, 3400, 2.2, false, 4);
INSERT INTO public.planet VALUES (11, 'Aethel 4', 550, 49244, 1.5, false, 5);
INSERT INTO public.planet VALUES (12, 'Vespera 12', 860, 143000, 0.9, false, 6);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Solis Prime', 4, 1392700, 4.6, 'Yellow Dwarf', 1);
INSERT INTO public.star VALUES (2, 'Arcturus Major', 36, 35000000, 7.1, 'Red Giant', 2);
INSERT INTO public.star VALUES (3, 'Vega Nova', 25, 3800000, 0.5, 'Main Sequence', 2);
INSERT INTO public.star VALUES (4, 'Sirius Void', 8, 2400000, 0.2, 'White Dwarf', 4);
INSERT INTO public.star VALUES (5, 'Antares Core', 550, 970000000, 0.0, 'Red Supergiant', 5);
INSERT INTO public.star VALUES (6, 'Rigel Nexus', 860, 109000000, 0.0, 'Blue Supergiant', 6);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: junction_light_year_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.junction_light_year_seq', 6, true);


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
-- Name: junction junction_check_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.junction
    ADD CONSTRAINT junction_check_id_key UNIQUE (check_id);


--
-- Name: junction junction_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.junction
    ADD CONSTRAINT junction_name_key UNIQUE (name);


--
-- Name: junction junction_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.junction
    ADD CONSTRAINT junction_pkey PRIMARY KEY (junction_id);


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

