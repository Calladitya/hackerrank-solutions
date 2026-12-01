-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/the-report/problem?isFullScreen=true
-- Problem     The Report
-- Difficulty  Medium
-- Subdomain   Basic Join
-- Platform    HackerRank
-- Language    mysql
-- Status      Accepted
-- Submitted   2026-12-01, 06:51 p.m.
-- ──────────────────────────────────────────────────

SELECT 
    CASE 
        WHEN g.grade < 8 THEN NULL 
        ELSE s.name 
    END AS name, 
    g.grade, 
    s.marks
FROM students s
JOIN grades g 
    ON s.marks BETWEEN g.min_mark AND g.max_mark
ORDER BY 
    g.grade DESC, 
    s.name ASC, 
    s.marks ASC;
