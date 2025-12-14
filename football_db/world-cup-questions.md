
# World Cup Database Questions

**Here are some SQL practice questions based on the world_cup_winners table:**

| Year | Country      | Continent     |
| ---- | ------------ | ------------- |
| 1930 | Uruguay      | South America |
| 1934 | Italy        | Europe        |
| 1938 | Italy        | Europe        |
| 1950 | Uruguay      | South America |
| 1954 | West Germany | Europe        |
| 1958 | Brazil       | South America |
| 1962 | Brazil       | South America |
| 1966 | England      | Europe        |
| 1970 | Brazil       | South America |
| 1974 | West Germany | Europe        |
| 1978 | Argentina    | South America |
| 1982 | Italy        | Europe        |
| 1986 | Argentina    | South America |
| 1990 | West Germany | Europe        |
| 1994 | Brazil       | South America |
| 1998 | France       | Europe        |
| 2002 | Brazil       | South America |
| 2006 | Italy        | Europe        |
| 2010 | Spain        | Europe        |
| 2014 | Germany      | Europe        |
| 2018 | France       | Europe        |
| 2022 | Argentina    | South America |

Question 1: How many times has each country won the World Cup?
Expected Answer: A table with country names and their win counts, ordered by count descending (Brazil: 5, Italy: 4, Argentina: 3, etc.)

```SQL
SELECT
    country,
    COUNT(id)
FROM
    world
GROUP BY
    country
ORDER BY
    COUNT(id)
DESC
```

Question 2: Which continent has won the most World Cups?
Expected Answer: Europe with a count of 12 wins

```SQL
SELECT
    continent,
    COUNT(id)
FROM
    world
GROUP BY
    continent
ORDER BY
    COUNT(id)
DESC
LIMIT 1
```

Question 3: List all World Cup winners from South America after 1970.
Expected Answer: Brazil (1994, 2002), Argentina (1978, 1986, 2022)

```SQL
SELECT
    *
FROM
    world
WHERE
    YEAR > 1970 AND continent = 'South America'
```

Question 4: How many World Cups have been won by European countries in the last 20 years (2002 onwards)?
Expected Answer: 7 (France 2018, Germany 2014, Spain 2010, Italy 2006, France 1998 - wait, that's before. Should be: France 2018, Germany 2014, Spain 2010, Italy 2006 = 4)

```SQL
SELECT
    continent,
    country,
    YEAR
FROM
    world
WHERE
    continent = 'Europe' AND YEAR >= 2002
```

Question 5: Find the country that won the World Cup the most, and how many times.
Expected Answer: Brazil with 5 wins

```SQL
SELECT
    country,
    COUNT(id)
FROM
    world
GROUP BY
    country
ORDER BY
    COUNT(id)
DESC
LIMIT 1
```

Question 6: List the years when a South American country won back-to-back World Cups (consecutive tournaments).
Expected Answer: 1958-1962 (Brazil), 1978-1982 (No - 1978 Argentina, 1982 Italy. So just 1958-1962 Brazil)

```SQL
SELECT DISTINCT w1.country
FROM world w1
JOIN world w2
  ON w1.country = w2.country
 AND w2.year = w1.year + 4
WHERE w1.continent = 'South America';
```

Question 7: How many different countries have won the World Cup?
Expected Answer: 8 different countries (Brazil, Italy, Uruguay, West Germany/Germany, England, Argentina, France, Spain)

```SQL
SELECT DISTINCT
    country
FROM
    world
```

Question 8: Which countries have won exactly 2 or 3 times?
Expected Answer: Argentina (3), France (2), England (1), Spain (1), Uruguay (2) - so Argentina (3), Uruguay (2), France (2)

```SQL
SELECT
    country,
    COUNT(id) AS wins
FROM
    world
GROUP BY
    country
HAVING
    wins IN(2, 3)
```