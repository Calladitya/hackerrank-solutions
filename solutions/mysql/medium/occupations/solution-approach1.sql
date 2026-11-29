-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/occupations/problem?isFullScreen=true
-- Problem     Occupations
-- Difficulty  Medium
-- Subdomain   Advanced Select
-- Platform    HackerRank
-- Language    mysql
-- Status      Accepted
-- Submitted   2026-11-29, 03:43 p.m.
-- ──────────────────────────────────────────────────

WITH Ranked AS (
    SELECT
        name,
        occupation,
        ROW_NUMBER() OVER (
            PARTITION BY occupation
            ORDER BY name
        ) AS Row_occ
    FROM occupations
)

SELECT
    MAX(CASE WHEN occupation = 'Doctor' THEN name END) AS Doctor,
    MAX(CASE WHEN occupation = 'Professor' THEN name END) AS Professor,
    MAX(CASE WHEN occupation = 'Singer' THEN name END) AS Singer,
    MAX(CASE WHEN occupation = 'Actor' THEN name END) AS Actor
FROM Ranked
GROUP BY Row_occ
ORDER BY Row_occ;
