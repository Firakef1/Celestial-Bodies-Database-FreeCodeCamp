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
-- Name: commet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.commet (
    commet_id integer NOT NULL,
    name character varying(40) NOT NULL,
    commet_type character varying(40)
);


ALTER TABLE public.commet OWNER TO freecodecamp;

--
-- Name: commet_commet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.commet_commet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.commet_commet_id_seq OWNER TO freecodecamp;

--
-- Name: commet_commet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.commet_commet_id_seq OWNED BY public.commet.commet_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(40) NOT NULL,
    galaxy_type character varying(400),
    discription text,
    distance_from_earth_in_light_years numeric(15,4)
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
    name character varying(40) NOT NULL,
    age_in_millions_of_years numeric(10,4),
    distance_from_earth_in_light_years numeric(10,4),
    has_life boolean,
    planet_id integer,
    is_spherical boolean,
    discription text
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
    name character varying(40) NOT NULL,
    age_in_millions_of_years numeric(10,4),
    distance_from_earth_in_light_years numeric(10,4),
    planet_type character varying(40),
    has_life boolean,
    number_of_moons integer,
    star_id integer,
    discription text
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
    name character varying(40) NOT NULL,
    age_in_millions_of_years numeric(10,4),
    distance_from_earth_in_light_years numeric(10,4),
    galaxy_id integer,
    number_of_planet integer,
    discription text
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
-- Name: commet commet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.commet ALTER COLUMN commet_id SET DEFAULT nextval('public.commet_commet_id_seq'::regclass);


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
-- Data for Name: commet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.commet VALUES (1, 'Halley', 'Periodic');
INSERT INTO public.commet VALUES (2, 'Hale-Bopp', 'Long-period');
INSERT INTO public.commet VALUES (3, 'NEOWISE', 'Long-period');


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Andromeda Galaxy', 'Spiral', 'Andromeda is the largest and most massive galaxy in our Local Group. It features prominent spiral arms wrapping around a bright, dense core filled with old stars, and it is currently on a collision course to merge with our Milky Way in about 4.5 billion years.', NULL);
INSERT INTO public.galaxy VALUES (3, 'Sagittarius Dwarf Elliptical Galaxy', 'Elliptical', ' This is a small, compact, football-shaped satellite galaxy. Because it is so close to us, the immense gravitational pull of the Milky Way is actively tearing it apart, stretching its stars into a long cosmic loop as it gets absorbed into our own galaxy.', NULL);
INSERT INTO public.galaxy VALUES (4, 'Triangulum Galaxy', 'Spiral', ' This is the third-largest member of our Local Group, right behind Andromeda and the Milky Way. It is a "grand design" spiral galaxy with no central bar structure, known for its extremely rapid rate of new star birth occurring across its loosely wound arms.', NULL);
INSERT INTO public.galaxy VALUES (5, 'Sombrero Galaxy', 'Lenticular / Spiral Hybrid', ' Viewed nearly edge-on from Earth, this galaxy looks exactly like a broad-brimmed Mexican hat. It features an unusually large, bulbous central core of old stars surrounded by a thick, piercing ring of dark cosmic dust lanes where intense star formation occurs.', NULL);
INSERT INTO public.galaxy VALUES (6, 'Whirlpool Galaxy', 'Spiraol', ' The Whirlpool was the first galaxy in history to be classified as having a spiral structure. It is famously locked in a violent, long-term gravitational tug-of-war with a much smaller companion dwarf galaxy (M51b), which is heavily distorting its outer arms and sparking immense bursts of cosmic star creation.', NULL);
INSERT INTO public.galaxy VALUES (7, 'Milky Way', 'Barred Spiral', 'The Milky Way is a massive, disk-shaped galaxy featuring a central, rectangular bar of old stars rather than a simple round core. Extending from this central bar are several majestic, sweeping spiral arms wrapped in gas, dust, and billions of stars—including our Solar System, which resides in a minor branch called the Orion Arm.', 0.0000);
INSERT INTO public.galaxy VALUES (2, 'Large Magellanic Cloud', 'Irregular', 'This is a chaotic, disrupted satellite galaxy orbiting the Milky Way. It has no defined symmetry or structure, but it is incredibly rich in gas and cosmic dust, making it a hotbed for rapid, violent new star formation.', 160000.0000);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'The Moon', 4510.0000, 0.0000, false, 3, true, 'Earth only natural satellite and the fifth largest moon in the Solar System.');
INSERT INTO public.moon VALUES (2, 'Phobos', 4500.0000, 0.0000, false, 4, false, 'The larger and closer of the two Martian moons, heavily cratered and irregularly shaped.');
INSERT INTO public.moon VALUES (3, 'Deimos', 4500.0000, 0.0000, false, 4, false, 'The smaller and more distant moon of Mars, with a smoother appearance due to thick dust layers.');
INSERT INTO public.moon VALUES (4, 'Io', 4500.0000, 0.0000, false, 5, true, 'The most volcanically active world in the Solar System, covered in yellow sulfur deserts.');
INSERT INTO public.moon VALUES (5, 'Europa', 4500.0000, 0.0000, false, 5, true, 'Features a smooth icy crust overlaying a subsurface liquid water ocean that could potentially host life.');
INSERT INTO public.moon VALUES (6, 'Ganymede', 4500.0000, 0.0000, false, 5, true, 'The largest moon in the entire Solar System, even bigger than the planet Mercury.');
INSERT INTO public.moon VALUES (7, 'Callisto', 4500.0000, 0.0000, false, 5, true, 'An ancient, heavily cratered moon with one of the oldest landscapes in our planetary neighborhood.');
INSERT INTO public.moon VALUES (8, 'Amalthea', 4500.0000, 0.0000, false, 5, false, 'An icy, potato-shaped inner moon of Jupiter that radiates more heat than it receives from the Sun.');
INSERT INTO public.moon VALUES (9, 'Titan', 4500.0000, 0.0000, false, 6, true, 'Massive moon boasting a thick, nitrogen-rich atmosphere and surface lakes of liquid methane.');
INSERT INTO public.moon VALUES (10, 'Enceladus', 4500.0000, 0.0000, false, 6, true, 'Geologically active moon with high-pressure ice geysers erupting from a global hidden ocean.');
INSERT INTO public.moon VALUES (11, 'Mimas', 4500.0000, 0.0000, false, 6, true, 'Famous for its giant Herschel impact crater, making it look exactly like the Death Star.');
INSERT INTO public.moon VALUES (12, 'Iapetus', 4500.0000, 0.0000, false, 6, true, 'A unique two-toned moon with one starkly dark hemisphere and one brilliantly bright hemisphere.');
INSERT INTO public.moon VALUES (13, 'Rhea', 4500.0000, 0.0000, false, 6, true, 'A heavily cratered, airless icy body and the second-largest moon orbiting Saturn.');
INSERT INTO public.moon VALUES (14, 'Dione', 4500.0000, 0.0000, false, 6, true, 'Features dramatic bright ice cliffs on its trailing side caused by ancient tectonic activity.');
INSERT INTO public.moon VALUES (15, 'Titania', 4500.0000, 0.0000, false, 7, true, 'The largest moon of Uranus, marked by massive valleys and deep impact fault lines.');
INSERT INTO public.moon VALUES (16, 'Oberon', 4500.0000, 0.0000, false, 7, true, 'The outermost large moon of Uranus, heavily cratered and covered in mysterious dark material.');
INSERT INTO public.moon VALUES (17, 'Umbriel', 4500.0000, 0.0000, false, 7, true, 'The darkest of the large Uranian moons, reflecting very little sunlight from its icy terrain.');
INSERT INTO public.moon VALUES (18, 'Ariel', 4500.0000, 0.0000, false, 7, true, 'The brightest and youngest-looking moon of Uranus, indicating recent geological activity.');
INSERT INTO public.moon VALUES (19, 'Triton', 4500.0000, 0.0000, false, 8, true, 'A frozen moon that orbits Neptune backward, likely captured from the distant Kuiper Belt.');
INSERT INTO public.moon VALUES (20, 'Proteus', 4500.0000, 0.0000, false, 8, false, 'One of the darkest objects in space and the second-largest moon orbiting Neptune.');


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 4500.0000, 0.0000, 'Terrestrial', false, 0, 1, 'The smallest planet in our solar system and the closest to the Sun.');
INSERT INTO public.planet VALUES (2, 'Venus', 4500.0000, 0.0000, 'Terrestrial', false, 0, 1, 'Spinning in the opposite direction of most planets, Venus has a thick, toxic atmosphere.');
INSERT INTO public.planet VALUES (3, 'Earth', 4540.0000, 0.0000, 'Terrestrial', true, 1, 1, 'Our home planet and the only astronomical object known to harbor life.');
INSERT INTO public.planet VALUES (4, 'Mars', 4500.0000, 0.0000, 'Terrestrial', false, 2, 1, 'A dusty, cold, desert world with a very thin atmosphere, known as the Red Planet.');
INSERT INTO public.planet VALUES (5, 'Jupiter', 4600.0000, 0.0000, 'Gas Giant', false, 95, 1, 'The largest planet in our solar system, more than twice as massive as all other planets combined.');
INSERT INTO public.planet VALUES (6, 'Saturn', 4500.0000, 0.0000, 'Gas Giant', false, 146, 1, 'Adorned with a dazzling, complex system of icy rings, it is a massive gas giant.');
INSERT INTO public.planet VALUES (7, 'Uranus', 4500.0000, 0.0000, 'Ice Giant', false, 28, 1, 'An ice giant that uniquely rotates on a nearly ninety-degree tilt from the plane of its orbit.');
INSERT INTO public.planet VALUES (8, 'Neptune', 4500.0000, 0.0000, 'Ice Giant', false, 16, 1, 'The eighth and most distant major planet orbiting our Sun, known for its dark, cold supersonic winds.');
INSERT INTO public.planet VALUES (9, 'Proxima Centauri b', 4850.0000, 4.2400, 'Terrestrial', false, 0, 2, 'An exoplanet orbiting within the habitable zone of its red dwarf star.');
INSERT INTO public.planet VALUES (10, 'Proxima Centauri c', 4850.0000, 4.2400, 'Super-Earth', false, 0, 2, 'A massive exoplanet candidate orbiting much further out into the frozen depths of its system.');
INSERT INTO public.planet VALUES (11, 'Kepler-90 b', 2000.0000, 2540.0000, 'Super-Earth', false, 0, 5, 'An extremely hot inner planet that orbits its host star in just seven Earth days.');
INSERT INTO public.planet VALUES (12, 'Kepler-90 i', 2000.0000, 2540.0000, 'Super-Earth', false, 0, 5, 'A sizzling rocky planet that was famously discovered using machine learning algorithms.');


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'The Sun', 4600.0000, 0.0000, 7, 8, 'A yellow dwarf star sitting at the center of our solar system. It generates energy through hydrogen fusion and accounts for 99.8% of the total mass in our system.');
INSERT INTO public.star VALUES (2, 'Proxima Centauri', 4850.0000, 4.2400, 7, 2, 'A faint red dwarf star that is our closest neighboring stellar system. It is too dim to see with the naked eye and emits frequent stellar flares.');
INSERT INTO public.star VALUES (3, 'Sirius A', 240.0000, 8.6000, 7, 0, 'A blazing blue-white main sequence star that is the brightest star in Earth night sky. It is roughly twice the mass of our Sun and has a white dwarf companion star named Sirius B.');
INSERT INTO public.star VALUES (4, 'Vega', 455.0000, 25.0000, 7, 0, 'A hot, rapidly rotating white star that bulges significantly at its equator. Historically, it served as the baseline zero point calibration standard for evaluating stellar brightness.');
INSERT INTO public.star VALUES (5, 'Kepler-90', 2000.0000, 2540.0000, 7, 8, 'A yellow-white main sequence star slightly larger and hotter than our Sun. It famously ties the Sun for the highest number of confirmed planets orbiting a single star system.');
INSERT INTO public.star VALUES (6, 'Betelgeuse', 10.0000, 600.0000, 7, 0, 'A massive, violent red supergiant marking the right shoulder of the Orion constellation. It is nearing the end of its life cycle and is destined to collapse into a spectacular supernova within the next 100000 years.');


--
-- Name: commet_commet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.commet_commet_id_seq', 3, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 7, true);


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
-- Name: commet commet_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.commet
    ADD CONSTRAINT commet_name_key UNIQUE (name);


--
-- Name: commet commet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.commet
    ADD CONSTRAINT commet_pkey PRIMARY KEY (commet_id);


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
