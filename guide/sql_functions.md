# Functions

**CONCAT :**

```SQL
SELECT
    CONCAT(COUNTRY, ' ', YEAR, ' ', CONTINENT) AS COUNTRY_YEAR
FROM
    WORLD
```

**LOWER | UPPER :**

```SQL
SELECT
    LOWER(COUNTRY) AS COUNTRY
FROM
    WORLD;
```

```SQL
SELECT
    UPPER(COUNTRY) AS UPPER_COUNTRY
FROM
    WORLD
```

**TRIM :**

```SQL
SELECT
    *
FROM
    WORLD
WHERE
    TRIM(CONCAT(COUNTRY, ' ')) = 'Uruguay'
```

**REPLACE :**

```SQL
SELECT
    '0-123-456-789' AS PHONE_NUMBER,
    REPLACE('0-123-456-789', '-', '') AS CLEAN_PHONE_NUMBER
```

**LENGTH (LEN() SQL Server) :**

```SQL
SELECT
    LENGTH('0-123-456-789') AS LEN_PHONE_NUMBER, -- 13
    LENGTH(REPLACE('0-123-456-789', '-', '')) AS LEN_CLEAN_PHONE_NUMBER -- 10
```

**LEFT | RIGHT :**

```SQL
SELECT
    LEFT('Algeria', 3) -- Alg
```

```SQL
SELECT
    RIGHT('Algeria', 3) --ria
```

**SUBSTRING :**

```SQL
SELECT
    SUBSTRING('Algeria', 2, 3) -- lge
```

```SQL
SELECT
    SUBSTRING('Algeria', 3) -- geria
```
