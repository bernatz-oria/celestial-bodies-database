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
    name character varying(100) NOT NULL,
    star_id integer,
    notes text NOT NULL,
    orbital_period_years integer NOT NULL,
    nucleus_km numeric(8,2),
    is_periodic boolean DEFAULT true NOT NULL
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
    name character varying(100) NOT NULL,
    description text NOT NULL,
    galaxy_type character varying(50) NOT NULL,
    age_in_millions_of_years integer NOT NULL,
    diameter_light_years integer NOT NULL,
    distance_from_earth numeric(12,2),
    has_life boolean DEFAULT false NOT NULL,
    is_spherical boolean DEFAULT false NOT NULL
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
    description text NOT NULL,
    radius_km integer NOT NULL,
    orbital_days integer NOT NULL,
    distance_from_planet_km numeric(12,2),
    is_tidally_locked boolean DEFAULT true NOT NULL,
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
    description text NOT NULL,
    orbital_period_days integer NOT NULL,
    moon_count integer NOT NULL,
    gravity_m_s2 numeric(6,2),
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
    description text NOT NULL,
    temperature_kelvin integer NOT NULL,
    mass_solar_units integer NOT NULL,
    radius_ratio numeric(10,3),
    is_visible boolean DEFAULT true NOT NULL,
    is_main_sequence boolean DEFAULT true NOT NULL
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

INSERT INTO public.comet VALUES (1, 'Halley', 1, 'Visible aproximadamente cada 75-76 años.', 76, 11.00, true);
INSERT INTO public.comet VALUES (2, 'Hale-Bopp', 1, 'Gran cometa de período muy largo.', 2533, 60.00, true);
INSERT INTO public.comet VALUES (3, 'Encke', 1, 'Período orbital corto.', 3, 4.80, true);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Nuestra galaxia espiral barrada.', 'Spiral', 13600, 105700, 0.00, true, false);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'Galaxia espiral más cercana a la Vía Láctea.', 'Spiral', 10000, 220000, 2537000.00, false, false);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'Miembro del Grupo Local con intensa formación estelar.', 'Spiral', 12000, 60000, 2730000.00, false, false);
INSERT INTO public.galaxy VALUES (4, 'Sombrero', 'Núcleo brillante con un gran bulbo.', 'Lenticular', 13250, 49000, 29300000.00, false, true);
INSERT INTO public.galaxy VALUES (5, 'Whirlpool', 'Galaxia espiral en interacción con NGC 5195.', 'Spiral', 400, 76900, 23000000.00, false, false);
INSERT INTO public.galaxy VALUES (6, 'Messier 87', 'Galaxia elíptica supergigante en Virgo.', 'Elliptical', 13240, 120000, 53500000.00, false, true);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 3, 'Satélite natural de la Tierra.', 1737, 27, 384400.00, true, false);
INSERT INTO public.moon VALUES (2, 'Phobos', 4, 'Luna interior de Marte.', 11, 1, 9376.00, true, false);
INSERT INTO public.moon VALUES (3, 'Deimos', 4, 'Luna exterior de Marte.', 6, 1, 23463.00, true, false);
INSERT INTO public.moon VALUES (4, 'Io', 5, 'Cuerpo volcánicamente más activo.', 1821, 2, 421700.00, true, true);
INSERT INTO public.moon VALUES (5, 'Europa', 5, 'Océano subsuperficial bajo corteza de hielo.', 1560, 4, 671034.00, true, true);
INSERT INTO public.moon VALUES (6, 'Ganymede', 5, 'Luna más grande del Sistema Solar.', 2634, 7, 1070412.00, true, true);
INSERT INTO public.moon VALUES (7, 'Callisto', 5, 'Superficie muy craterizada.', 2410, 17, 1882709.00, true, false);
INSERT INTO public.moon VALUES (8, 'Amalthea', 5, 'Luna interior irregular de Júpiter.', 83, 1, 181366.00, true, false);
INSERT INTO public.moon VALUES (9, 'Himalia', 5, 'Mayor satélite irregular de Júpiter.', 85, 250, 11460000.00, false, false);
INSERT INTO public.moon VALUES (10, 'Titan', 6, 'Atmósfera densa y lagos de metano.', 2575, 16, 1221870.00, true, true);
INSERT INTO public.moon VALUES (11, 'Enceladus', 6, 'Géiseres de agua en el polo sur.', 252, 1, 237948.00, true, true);
INSERT INTO public.moon VALUES (12, 'Mimas', 6, 'Gran cráter Herschel.', 198, 1, 185539.00, true, false);
INSERT INTO public.moon VALUES (13, 'Rhea', 6, 'Segunda luna más grande de Saturno.', 764, 5, 527108.00, true, false);
INSERT INTO public.moon VALUES (14, 'Iapetus', 6, 'Coloración bicolor característica.', 735, 79, 3560820.00, true, false);
INSERT INTO public.moon VALUES (15, 'Dione', 6, 'Acantilados de hielo brillantes.', 561, 3, 377396.00, true, false);
INSERT INTO public.moon VALUES (16, 'Tethys', 6, 'Sistema de cañones Ithaca Chasma.', 531, 2, 294619.00, true, false);
INSERT INTO public.moon VALUES (17, 'Titania', 7, 'Mayor luna de Urano.', 788, 9, 435910.00, true, false);
INSERT INTO public.moon VALUES (18, 'Oberon', 7, 'Luna exterior mayor de Urano.', 761, 13, 583520.00, true, false);
INSERT INTO public.moon VALUES (19, 'Miranda', 7, 'Relieve extremadamente variado.', 236, 1, 129390.00, true, false);
INSERT INTO public.moon VALUES (20, 'Triton', 8, 'Órbita retrógrada, probable objeto del Cinturón de Kuiper.', 1353, 6, 354759.00, true, true);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 1, 'Planeta rocoso más cercano al Sol.', 88, 0, 3.70, false, false);
INSERT INTO public.planet VALUES (2, 'Venus', 1, 'Atmósfera densa y efecto invernadero extremo.', 225, 0, 8.87, false, false);
INSERT INTO public.planet VALUES (3, 'Earth', 1, 'Único planeta conocido con vida.', 365, 1, 9.81, true, false);
INSERT INTO public.planet VALUES (4, 'Mars', 1, 'Planeta rojo con casquetes polares.', 687, 2, 3.72, false, false);
INSERT INTO public.planet VALUES (5, 'Jupiter', 1, 'Gigante gaseoso más grande del Sistema Solar.', 4333, 95, 24.79, false, true);
INSERT INTO public.planet VALUES (6, 'Saturn', 1, 'Famoso por su sistema de anillos.', 10759, 146, 10.44, false, true);
INSERT INTO public.planet VALUES (7, 'Uranus', 1, 'Gigante de hielo con rotación inclinada.', 30688, 28, 8.69, false, true);
INSERT INTO public.planet VALUES (8, 'Neptune', 1, 'Gigante de hielo con vientos supersónicos.', 60195, 16, 11.15, false, true);
INSERT INTO public.planet VALUES (9, 'Proxima b', 2, 'Exoplaneta rocoso en zona habitable.', 11, 0, 10.90, false, false);
INSERT INTO public.planet VALUES (10, 'Proxima c', 2, 'Candidato a super-Tierra distante.', 1928, 0, 14.00, false, false);
INSERT INTO public.planet VALUES (11, 'Sirius Ab-1', 3, 'Exoplaneta ficticio de prueba para el taller.', 400, 1, 9.50, false, false);
INSERT INTO public.planet VALUES (12, 'Mirach-1', 5, 'Planeta de prueba en órbita amplia.', 1200, 2, 12.30, false, false);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 1, 'Estrella enana amarilla del Sistema Solar.', 5778, 1, 1.000, true, true);
INSERT INTO public.star VALUES (2, 'Proxima Centauri', 1, 'Enana roja más cercana al Sol.', 3042, 1, 0.154, false, true);
INSERT INTO public.star VALUES (3, 'Sirius A', 1, 'Estrella más brillante del cielo nocturno.', 9940, 2, 1.711, true, true);
INSERT INTO public.star VALUES (4, 'Alpheratz', 2, 'Sistema estelar brillante en Andrómeda.', 13800, 4, 2.700, true, true);
INSERT INTO public.star VALUES (5, 'Mirach', 2, 'Gigante roja visible en Andrómeda.', 3842, 3, 100.000, true, false);
INSERT INTO public.star VALUES (6, 'M33-X7', 3, 'Sistema binario masivo en Triángulo.', 35000, 70, 15.000, false, false);


--
-- Name: comet_comet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.comet_comet_id_seq', 3, true);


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
-- Name: comet comet_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.comet
    ADD CONSTRAINT comet_name_key UNIQUE (name);


--
-- Name: comet comet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.comet
    ADD CONSTRAINT comet_pkey PRIMARY KEY (comet_id);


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

