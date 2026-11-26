-- COME 381 - Section D: Relational Algebra Queries

-- D1: Selection and Projection
\echo '=== D1: Operas longer than 140 minutes ==='
SELECT title, duration_minutes
FROM opera
WHERE duration_minutes > 140
ORDER BY title;

-- D2: Join
\echo '=== D2: Performances with opera titles ==='
SELECT p.performance_id, o.title, p.performance_date, p.venue
FROM performance p
JOIN opera o ON p.opera_id = o.opera_id
ORDER BY p.performance_id;

-- D3: Union
\echo '=== D3: Artists who are Soprano or Tenor ==='
SELECT full_name, role
FROM artist
WHERE role = 'Soprano'
UNION
SELECT full_name, role
FROM artist
WHERE role = 'Tenor'
ORDER BY full_name;

-- D4: Difference using EXCEPT
\echo '=== D4A: Artists not cast in any Verdi opera - EXCEPT ==='
SELECT artist_id, full_name
FROM artist
EXCEPT
SELECT a.artist_id, a.full_name
FROM artist a
JOIN opera_cast oc ON a.artist_id = oc.artist_id
JOIN opera o ON oc.opera_id = o.opera_id
WHERE o.composer = 'Verdi'
ORDER BY artist_id;

-- D4: Same difference using NOT EXISTS
\echo '=== D4B: Artists not cast in any Verdi opera - NOT EXISTS ==='
SELECT a.artist_id, a.full_name
FROM artist a
WHERE NOT EXISTS (
    SELECT 1
    FROM opera_cast oc
    JOIN opera o ON oc.opera_id = o.opera_id
    WHERE oc.artist_id = a.artist_id
      AND o.composer = 'Verdi'
)
ORDER BY a.artist_id;

-- D5: Rename and Self-Join
\echo '=== D5: Pairs of artists with the same role ==='
SELECT a.full_name AS artist_one,
       b.full_name AS artist_two,
       a.role
FROM artist AS a
JOIN artist AS b
  ON a.role = b.role
 AND a.artist_id < b.artist_id
ORDER BY a.role, a.full_name;

-- D6: Division
-- Find artists cast in every opera composed by Verdi.
\echo '=== D6: Artists cast in every Verdi opera ==='
SELECT a.artist_id, a.full_name
FROM artist a
WHERE NOT EXISTS (
    SELECT 1
    FROM opera o
    WHERE o.composer = 'Verdi'
      AND NOT EXISTS (
          SELECT 1
          FROM opera_cast oc
          WHERE oc.opera_id = o.opera_id
            AND oc.artist_id = a.artist_id
      )
)
ORDER BY a.artist_id;
