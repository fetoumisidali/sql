CREATE TABLE world(
    id PRIMARY KEY AUTO_INCREMENT,
    year INT(4) UNIQUE
    country VARCHAR(100) NOT NULL,
    continent VARCHAR(100) NOT NULL
);

-- CREATE TABLE world(
--     id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY ,
--     year INT UNIQUE,
--     country VARCHAR(100) NOT NULL,
--     continent VARCHAR(100) NOT NULL
-- )


INSERT INTO world (year, country, continent) VALUES
(1930, 'Uruguay', 'South America'),
(1934, 'Italy', 'Europe'),
(1938, 'Italy', 'Europe'),
(1950, 'Uruguay', 'South America'),
(1954, 'West Germany', 'Europe'),
(1958, 'Brazil', 'South America'),
(1962, 'Brazil', 'South America'),
(1966, 'England', 'Europe'),
(1970, 'Brazil', 'South America'),
(1974, 'West Germany', 'Europe'),
(1978, 'Argentina', 'South America'),
(1982, 'Italy', 'Europe'),
(1986, 'Argentina', 'South America'),
(1990, 'West Germany', 'Europe'),
(1994, 'Brazil', 'South America'),
(1998, 'France', 'Europe'),
(2002, 'Brazil', 'South America'),
(2006, 'Italy', 'Europe'),
(2010, 'Spain', 'Europe'),
(2014, 'Germany', 'Europe'),
(2018, 'France', 'Europe'),
(2022, 'Argentina', 'South America');