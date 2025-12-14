# UCL Winners Database - SQL Practice Questions

## Easy Questions

1. **List all champions from Spain**
   - Display the club name and year for all Spanish teams that won the UEFA Champions League.

```SQL
SELECT
    club,
    YEAR
FROM
    ucl_winners
WHERE
    country = 'Spain'
```

2. **Find the most recent winner**
   - Show the club name, country, and year of the most recent Champions League winner (i show recent 5).

```SQL
SELECT
    club,
    country,
    YEAR
FROM
    ucl_winners
ORDER BY
    YEAR
DESC
LIMIT 5
```


3. **Count total champions**
   - How many total Champions League victories are recorded in the database?

```SQL
SELECT
    COUNT(id) AS total_wins
FROM
    ucl_winners
```


4. **Find all English winners**
   - List all clubs from England that have won the Champions League, ordered by year.

```SQL
SELECT
    club,
    YEAR
FROM
    ucl_winners
WHERE
    country = 'England'
ORDER BY
    YEAR
DESC
```

5. **Get unique countries**
   - Show a list of all countries that have had at least one Champions League winner.

```SQL
SELECT DISTINCT
    country
FROM
    ucl_winners
```

## Medium Questions

6. **Count wins by club**
   - How many times has each club won the Champions League? Show the club name and number of victories, ordered from most to least wins.

```SQL
SELECT DISTINCT
    club,
    COUNT(id) -- with how many times they won
FROM
    ucl_winners
GROUP BY
    club
ORDER BY
    COUNT(id)
DESC    
```

7. **Which club won in the 1980s?**
   - Find all clubs that won the Champions League during the decade of the 1980s (1980-1989).

```SQL
SELECT
    club,
    YEAR
FROM
    ucl_winners
WHERE
    YEAR BETWEEN 1980 AND 1989
```

8. **Real Madrid's victories**
   - In which years did Real Madrid win the Champions League?

```SQL
SELECT
    club,
    YEAR
FROM
    ucl_winners
WHERE
    club = 'Real Madrid'
```

9. **Countries with multiple winners**
   - Which countries have produced more than one different Champions League-winning club?

```SQL
SELECT --solved with AI 
    country,
    count(DISTINCT club) as clubs
FROM
    ucl_winners
GROUP BY country
HAVING clubs > 1
```


10. **Winners from Italy**
    - Count how many times Italian clubs have won the Champions League in total.

```SQL
SELECT
    country,
    COUNT(id)
FROM
    ucl_winners
WHERE
    country = 'Italy'
```

11. **First winner from each country**
    - Show the first (earliest) year a Champions League was won by a club from each country.

```SQL
SELECT
    country,
    club,
    MIN(year) as first_win
FROM
    ucl_winners
GROUP BY
    country
ORDER BY
    first_win ASC
```

## Hard Questions

12. **Most successful club**
    - Which club has won the Champions League the most times, and in how many years did they win?

```SQL
SELECT
    club,
    COUNT(id)
FROM
    ucl_winners
GROUP BY
    club
ORDER BY
    COUNT(id)
DESC
LIMIT 1
```

13. **Back-to-back champions**
    - Find all instances where the same club won the Champions League in consecutive years.

14. **Dominant decades**
    - For each decade (1950s, 1960s, 1970s, etc.), show which country had the most Champions League victories.

15. **Teams that won only once**
    - List all clubs that have won the Champions League exactly once, with the year they won.

16. **German clubs analysis**
    - How many times have West German or German clubs won the Champions League combined? (Hint: Consider "West Germany" and "Germany" separately, then together)

17. **Spain vs. England rivalry**
    - Compare the total number of Champions League wins between Spain and England. Which country has more victories?

18. **Long gaps between wins**
    - For clubs that have won the Champions League more than once, find the club with the largest gap (in years) between any two of their victories.

## Expert Questions

19. **Consecutive years analysis**
    - Find the longest streak of consecutive years where the same club won the Champions League.

20. **Win distribution by era**
    - Count how many times the Champions League was won by clubs from each country, grouped by 10-year periods (1950-1959, 1960-1969, etc.).

21. **Country dominance trend**
    - Show the top 3 countries by total Champions League wins, along with when each country had their first and last victory.

22. **Two-peat champions**
    - Which clubs have won the Champions League exactly twice? Show their win years and the gap between victories.

23. **Most active period**
    - In which 5-year period (e.g., 1990-1994) has there been the most turnover in champions (i.e., different clubs winning)?

24. **Recency score**
    - Rank the top 5 most successful clubs by total wins, and also show how recently each won (years since last victory, as of 2025).