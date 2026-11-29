-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/the-blunder/problem?isFullScreen=true
-- Problem     The Blunder
-- Difficulty  Easy
-- Subdomain   Aggregation
-- Platform    HackerRank
-- Language    mysql
-- Status      Accepted
-- Submitted   2026-11-29, 04:10 p.m.
-- ──────────────────────────────────────────────────

SELECT
    CEIL(AVG(salary) - AVG(REPLACE(salary, '0', '')))
FROM employees;
