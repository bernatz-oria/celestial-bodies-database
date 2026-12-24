
-- Reinicio limpio (opcional si el entorno lo permite)
DROP DATABASE IF EXISTS universe;
CREATE DATABASE universe;

\connect universe

-- 1. GALAXY (mín. 6 filas, >= 5 columnas)
CREATE TABLE galaxy (
    galaxy_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT NOT NULL,
    galaxy_type VARCHAR(50) NOT NULL,
    age_in_millions_of_years INT NOT NULL,
    diameter_light_years INT NOT NULL,
    distance_from_earth NUMERIC(12, 2),
    has_life BOOLEAN NOT NULL DEFAULT FALSE,
    is_spherical BOOLEAN NOT NULL DEFAULT FALSE
);

-- 2. STAR (mín. 6 filas, >= 5 columnas)
CREATE TABLE star (
    star_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    galaxy_id INT NOT NULL REFERENCES galaxy(galaxy_id),
    description TEXT NOT NULL,
    temperature_kelvin INT NOT NULL,
    mass_solar_units INT NOT NULL,
    radius_ratio NUMERIC(10, 3),
    is_visible BOOLEAN NOT NULL DEFAULT TRUE,
    is_main_sequence BOOLEAN NOT NULL DEFAULT TRUE
);

-- 3. PLANET (mín. 12 filas, >= 5 columnas)
CREATE TABLE planet (
    planet_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    star_id INT NOT NULL REFERENCES star(star_id),
    description TEXT NOT NULL,
    orbital_period_days INT NOT NULL,
    moon_count INT NOT NULL,
    gravity_m_s2 NUMERIC(6, 2),
    has_life BOOLEAN NOT NULL DEFAULT FALSE,
    has_rings BOOLEAN NOT NULL DEFAULT FALSE
);

-- 4. MOON (mín. 20 filas, >= 5 columnas)
CREATE TABLE moon (
    moon_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    planet_id INT NOT NULL REFERENCES planet(planet_id),
    description TEXT NOT NULL,
    radius_km INT NOT NULL,
    orbital_days INT NOT NULL,
    distance_from_planet_km NUMERIC(12, 2),
    is_tidally_locked BOOLEAN NOT NULL DEFAULT TRUE,
    has_atmosphere BOOLEAN NOT NULL DEFAULT FALSE
);

-- 5. COMET (tabla extra: mín. 3 filas, >= 3 columnas)
CREATE TABLE comet (
    comet_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    star_id INT REFERENCES star(star_id),
    notes TEXT NOT NULL,
    orbital_period_years INT NOT NULL,
    nucleus_km NUMERIC(8, 2),
    is_periodic BOOLEAN NOT NULL DEFAULT TRUE
);

-- Datos GALAXY (6)
INSERT INTO galaxy (name, description, galaxy_type, age_in_millions_of_years, diameter_light_years, distance_from_earth, has_life, is_spherical) VALUES
('Milky Way', 'Nuestra galaxia espiral barrada.', 'Spiral', 13600, 105700, 0.00, TRUE, FALSE),
('Andromeda', 'Galaxia espiral más cercana a la Vía Láctea.', 'Spiral', 10000, 220000, 2537000.00, FALSE, FALSE),
('Triangulum', 'Miembro del Grupo Local con intensa formación estelar.', 'Spiral', 12000, 60000, 2730000.00, FALSE, FALSE),
('Sombrero', 'Núcleo brillante con un gran bulbo.', 'Lenticular', 13250, 49000, 29300000.00, FALSE, TRUE),
('Whirlpool', 'Galaxia espiral en interacción con NGC 5195.', 'Spiral', 400, 76900, 23000000.00, FALSE, FALSE),
('Messier 87', 'Galaxia elíptica supergigante en Virgo.', 'Elliptical', 13240, 120000, 53500000.00, FALSE, TRUE);

-- Datos STAR (6)
INSERT INTO star (name, galaxy_id, description, temperature_kelvin, mass_solar_units, radius_ratio, is_visible, is_main_sequence) VALUES
('Sun', 1, 'Estrella enana amarilla del Sistema Solar.', 5778, 1, 1.000, TRUE, TRUE),
('Proxima Centauri', 1, 'Enana roja más cercana al Sol.', 3042, 1, 0.154, FALSE, TRUE),
('Sirius A', 1, 'Estrella más brillante del cielo nocturno.', 9940, 2, 1.711, TRUE, TRUE),
('Alpheratz', 2, 'Sistema estelar brillante en Andrómeda.', 13800, 4, 2.700, TRUE, TRUE),
('Mirach', 2, 'Gigante roja visible en Andrómeda.', 3842, 3, 100.000, TRUE, FALSE),
('M33-X7', 3, 'Sistema binario masivo en Triángulo.', 35000, 70, 15.000, FALSE, FALSE);

-- Datos PLANET (12)
INSERT INTO planet (name, star_id, description, orbital_period_days, moon_count, gravity_m_s2, has_life, has_rings) VALUES
('Mercury', 1, 'Planeta rocoso más cercano al Sol.', 88, 0, 3.70, FALSE, FALSE),
('Venus', 1, 'Atmósfera densa y efecto invernadero extremo.', 225, 0, 8.87, FALSE, FALSE),
('Earth', 1, 'Único planeta conocido con vida.', 365, 1, 9.81, TRUE, FALSE),
('Mars', 1, 'Planeta rojo con casquetes polares.', 687, 2, 3.72, FALSE, FALSE),
('Jupiter', 1, 'Gigante gaseoso más grande del Sistema Solar.', 4333, 95, 24.79, FALSE, TRUE),
('Saturn', 1, 'Famoso por su sistema de anillos.', 10759, 146, 10.44, FALSE, TRUE),
('Uranus', 1, 'Gigante de hielo con rotación inclinada.', 30688, 28, 8.69, FALSE, TRUE),
('Neptune', 1, 'Gigante de hielo con vientos supersónicos.', 60195, 16, 11.15, FALSE, TRUE),
('Proxima b', 2, 'Exoplaneta rocoso en zona habitable.', 11, 0, 10.90, FALSE, FALSE),
('Proxima c', 2, 'Candidato a super-Tierra distante.', 1928, 0, 14.00, FALSE, FALSE),
('Sirius Ab-1', 3, 'Exoplaneta ficticio de prueba para el taller.', 400, 1, 9.50, FALSE, FALSE),
('Mirach-1', 5, 'Planeta de prueba en órbita amplia.', 1200, 2, 12.30, FALSE, FALSE);

-- Datos MOON (20)
INSERT INTO moon (name, planet_id, description, radius_km, orbital_days, distance_from_planet_km, is_tidally_locked, has_atmosphere) VALUES
('Moon', 3, 'Satélite natural de la Tierra.', 1737, 27, 384400.00, TRUE, FALSE),
('Phobos', 4, 'Luna interior de Marte.', 11, 1, 9376.00, TRUE, FALSE),
('Deimos', 4, 'Luna exterior de Marte.', 6, 1, 23463.00, TRUE, FALSE),
('Io', 5, 'Cuerpo volcánicamente más activo.', 1821, 2, 421700.00, TRUE, TRUE),
('Europa', 5, 'Océano subsuperficial bajo corteza de hielo.', 1560, 4, 671034.00, TRUE, TRUE),
('Ganymede', 5, 'Luna más grande del Sistema Solar.', 2634, 7, 1070412.00, TRUE, TRUE),
('Callisto', 5, 'Superficie muy craterizada.', 2410, 17, 1882709.00, TRUE, FALSE),
('Amalthea', 5, 'Luna interior irregular de Júpiter.', 83, 1, 181366.00, TRUE, FALSE),
('Himalia', 5, 'Mayor satélite irregular de Júpiter.', 85, 250, 11460000.00, FALSE, FALSE),
('Titan', 6, 'Atmósfera densa y lagos de metano.', 2575, 16, 1221870.00, TRUE, TRUE),
('Enceladus', 6, 'Géiseres de agua en el polo sur.', 252, 1, 237948.00, TRUE, TRUE),
('Mimas', 6, 'Gran cráter Herschel.', 198, 1, 185539.00, TRUE, FALSE),
('Rhea', 6, 'Segunda luna más grande de Saturno.', 764, 5, 527108.00, TRUE, FALSE),
('Iapetus', 6, 'Coloración bicolor característica.', 735, 79, 3560820.00, TRUE, FALSE),
('Dione', 6, 'Acantilados de hielo brillantes.', 561, 3, 377396.00, TRUE, FALSE),
('Tethys', 6, 'Sistema de cañones Ithaca Chasma.', 531, 2, 294619.00, TRUE, FALSE),
('Titania', 7, 'Mayor luna de Urano.', 788, 9, 435910.00, TRUE, FALSE),
('Oberon', 7, 'Luna exterior mayor de Urano.', 761, 13, 583520.00, TRUE, FALSE),
('Miranda', 7, 'Relieve extremadamente variado.', 236, 1, 129390.00, TRUE, FALSE),
('Triton', 8, 'Órbita retrógrada, probable objeto del Cinturón de Kuiper.', 1353, 6, 354759.00, TRUE, TRUE);

-- Datos COMET (3)
INSERT INTO comet (name, star_id, notes, orbital_period_years, nucleus_km, is_periodic) VALUES
('Halley', 1, 'Visible aproximadamente cada 75-76 años.', 76, 11.00, TRUE),
('Hale-Bopp', 1, 'Gran cometa de período muy largo.', 2533, 60.00, TRUE),
('Encke', 1, 'Período orbital corto.', 3, 4.80, TRUE);
