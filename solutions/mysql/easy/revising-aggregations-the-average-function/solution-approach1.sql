-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/revising-aggregations-the-average-function/problem?isFullScreen=true
-- Problem     Revising Aggregations - Averages
-- Difficulty  Easy
-- Subdomain   Aggregation
-- Platform    HackerRank
-- Language    mysql
-- Status      Accepted
-- Submitted   2026-11-30, 01:41 a.m.
-- ──────────────────────────────────────────────────

SELECT AVG(POPULATION)
FROM CITY
WHERE DISTRICT='CALIFORNIA'
