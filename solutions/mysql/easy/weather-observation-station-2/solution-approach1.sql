-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/weather-observation-station-2/problem?isFullScreen=true
-- Problem     Weather Observation Station 2
-- Difficulty  Easy
-- Subdomain   Aggregation
-- Platform    HackerRank
-- Language    mysql
-- Status      Accepted
-- Submitted   2026-11-30, 12:16 a.m.
-- ──────────────────────────────────────────────────

SELECT 
  Round(sum(LAT_N),2),Round(sum(LONG_W),2)
  from STATION
