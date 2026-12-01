-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/harry-potter-and-wands/problem?isFullScreen=true
-- Problem     Ollivander's Inventory
-- Difficulty  Medium
-- Subdomain   Basic Join
-- Platform    HackerRank
-- Language    mysql
-- Status      Accepted
-- Submitted   2026-12-02, 02:36 a.m.
-- ──────────────────────────────────────────────────

SELECT 
    W.id, 
    P.age, 
    W.coins_needed, 
    W.power
FROM Wands W
JOIN Wands_Property P 
    ON W.code = P.code
WHERE P.is_evil = 0
  AND W.coins_needed = (
      SELECT MIN(W2.coins_needed)
      FROM Wands W2
      JOIN Wands_Property P2 
          ON W2.code = P2.code
      WHERE P2.is_evil = 0
        AND P2.age = P.age
        AND W2.power = W.power
  )
ORDER BY 
    W.power DESC, 
    P.age DESC;
