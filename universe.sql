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
    name character varying(50) NOT NULL,
    size_in_km integer NOT NULL,
    has_ice boolean DEFAULT false NOT NULL,
    description text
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
    name character varying(50) NOT NULL,
    age_in_millions_of_years numeric(5,0),
    description text,
    has_life boolean NOT NULL,
    is_bigger_than_the_milky_way boolean NOT NULL,
    size_in_light_years integer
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
    age_in_millions_of_years numeric(4,0),
    description text,
    size_in_km integer,
    is_spherical_in_shape boolean DEFAULT false NOT NULL,
    is_in_the_solar_system boolean DEFAULT false NOT NULL,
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
    name character varying(50) NOT NULL,
    age_in_millions_of_years numeric(4,0),
    description text,
    size_in_km integer,
    is_gas_giant boolean DEFAULT false NOT NULL,
    has_surface_water boolean DEFAULT false NOT NULL,
    star_id integer NOT NULL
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
    age_in_millions_of_years numeric(4,0),
    description text,
    size_in_km integer,
    remaining_lifespan_in_million_years integer,
    star_type character varying(20),
    has_planet boolean NOT NULL,
    is_visible_to_the_naked_eye boolean NOT NULL,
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

INSERT INTO public.asteroid VALUES (1, 'Ceres', 940, true, 'The largest object in the asteroid belt.');
INSERT INTO public.asteroid VALUES (2, 'Vesta', 525, false, 'A massive, rocky protoplanet asteroid.');
INSERT INTO public.asteroid VALUES (3, 'Eros', 16, false, 'The first near-Earth asteroid visited by a spacecraft.');


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 13600, 'Our home barred spiral galaxy.', true, false, 100000);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 10000, 'The closest major spiral galaxy to us.', false, true, 152000);
INSERT INTO public.galaxy VALUES (3, 'Alcyoneus', 12500, 'One of the largest known giant radio galaxies ever discovered.', false, true, 900000);
INSERT INTO public.galaxy VALUES (4, 'Sombrero Galaxy', 13200, 'An unbarred spiral galaxy with a massive, bright central bulge.', false, false, 50000);
INSERT INTO public.galaxy VALUES (5, 'Large Magellanic Cloud', 13000, 'A chaotic satellite dwarf galaxy orbiting the Milky Way.', false, false, 14000);
INSERT INTO public.galaxy VALUES (6, 'Triangulum', 12000, 'A smaller spiral galaxy in our local group.', false, false, 60000);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'The Moon', 4500, 'Earth''s only natural satellite.', 1737, true, true, 3);
INSERT INTO public.moon VALUES (2, 'Phobos', 4500, 'The larger, lumpy inner moon of Mars.', 11, false, true, 4);
INSERT INTO public.moon VALUES (3, 'Deimos', 4500, 'The smaller, smooth outer moon of Mars.', 6, false, true, 4);
INSERT INTO public.moon VALUES (4, 'Io', 4500, 'The most volcanically active body in the solar system.', 1821, true, true, 5);
INSERT INTO public.moon VALUES (5, 'Europa', 4500, 'Has a smooth icy surface covering a subsurface ocean.', 1560, true, true, 5);
INSERT INTO public.moon VALUES (6, 'Ganymede', 4500, 'The largest moon in the solar system, bigger than Mercury.', 2634, true, true, 5);
INSERT INTO public.moon VALUES (7, 'Callisto', 4500, 'A heavily cratered, ancient icy world.', 2410, true, true, 5);
INSERT INTO public.moon VALUES (8, 'Amalthea', 4500, 'An irregularly shaped, bright red inner moon.', 83, false, true, 5);
INSERT INTO public.moon VALUES (9, 'Himalia', 4500, 'The largest irregular satellite of Jupiter.', 67, false, true, 5);
INSERT INTO public.moon VALUES (10, 'Thebe', 4500, 'An inner satellite discovered by the Voyager 1 spacecraft.', 49, false, true, 5);
INSERT INTO public.moon VALUES (11, 'Elara', 4500, 'A small prograde irregular satellite.', 43, false, true, 5);
INSERT INTO public.moon VALUES (12, 'Titan', 4500, 'Saturn''s largest moon with a thick, dense atmosphere.', 2574, true, true, 6);
INSERT INTO public.moon VALUES (13, 'Rhea', 4500, 'A highly cratered moon made mostly of water-ice.', 763, true, true, 6);
INSERT INTO public.moon VALUES (14, 'Iapetus', 4500, 'Known for its distinct two-toned coloring.', 734, true, true, 6);
INSERT INTO public.moon VALUES (15, 'Dione', 4500, 'Features heavily cratered terrains and bright ice cliffs.', 561, true, true, 6);
INSERT INTO public.moon VALUES (16, 'Tethys', 4500, 'A frozen moon with a massive crater named Odysseus.', 531, true, true, 6);
INSERT INTO public.moon VALUES (17, 'Enceladus', 4500, 'Shoots massive plumes of water vapor out into space.', 252, true, true, 6);
INSERT INTO public.moon VALUES (18, 'Mimas', 4500, 'Nicknamed the Death Star moon due to its huge crater.', 198, true, true, 6);
INSERT INTO public.moon VALUES (19, 'Hyperion', 4500, 'An oddly porous moon resembling a giant sea sponge.', 135, false, true, 6);
INSERT INTO public.moon VALUES (20, 'Phoebe', 4500, 'A dark, retrograde moon captured from the Kuiper Belt.', 106, true, true, 6);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 4500, 'Smallest planet and closest to the Sun.', 2439, false, false, 1);
INSERT INTO public.planet VALUES (2, 'Venus', 4500, 'Planet with a runaway greenhouse effect.', 6051, false, false, 1);
INSERT INTO public.planet VALUES (3, 'Earth4', 540, 'Our home planet, thriving with life.', 6371, false, true, 1);
INSERT INTO public.planet VALUES (4, 'Mars', 4500, 'The dusty, cold desert Red Planet.', 3389, false, false, 1);
INSERT INTO public.planet VALUES (5, 'Jupiter', 4600, 'The largest gas giant in the system.', 69911, true, false, 1);
INSERT INTO public.planet VALUES (6, 'Saturn', 4500, 'Famous for its complex ring system.', 58232, true, false, 1);
INSERT INTO public.planet VALUES (7, 'Uranus', 4500, 'An ice giant with an extreme axial tilt.', 25362, true, false, 1);
INSERT INTO public.planet VALUES (8, 'Neptune', 4500, 'A cold, dark, wind-whipped ice giant.', 24622, true, false, 1);
INSERT INTO public.planet VALUES (9, 'Kepler-186f', 4000, 'The first validated Earth-size planet orbiting a distant star.', 7300, false, true, 6);
INSERT INTO public.planet VALUES (10, '55 Cancri e5000', 5000, 'A massive, ultra-hot rocky planet likely covered in diamonds.', 12100, false, false, 2);
INSERT INTO public.planet VALUES (11, 'HD 189733b6000', 6000, 'A deep blue gas giant planet where it rains glass sideways.', 80000, true, false, 2);
INSERT INTO public.planet VALUES (12, 'Proxima Centauri b', 4850, 'An Earth-sized exoplanet orbiting in the habitable zone.', 6800, false, true, 3);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 4600, 'The anchor star of our solar system.', 695700, 5000, 'Yellow Dwarf', true, true, 1);
INSERT INTO public.star VALUES (2, 'Sirius A', 240, 'The brightest star in Earth''s night sky.', 1189000, 700, 'White Main-Sequence', false, true, 1);
INSERT INTO public.star VALUES (3, 'Proxima Centauri', 4850, 'The closest known star to our Sun.', 104200, 4000000, 'Red Dwarf', true, false, 1);
INSERT INTO public.star VALUES (4, 'Betelgeuse', 10, 'A massive aging giant pulsing near the end of its life.', 617000000, 1, 'Red Supergiant', false, true, 1);
INSERT INTO public.star VALUES (5, 'Rigel', 8, 'A luminous, hot blue-white star illuminating space.', 54900000, 12, 'Blue Supergiant', false, true, 1);
INSERT INTO public.star VALUES (6, 'PA-99-N2', 3500, 'A distant, faint main sequence star in a neighboring galaxy.', 510000, 8000, 'Orange Dwarf', true, false, 2);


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

