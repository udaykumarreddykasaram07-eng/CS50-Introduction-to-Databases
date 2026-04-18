
-- *** The Lost Letter ***

SELECT address_id FROM scans WHERE package_id = 432 ORDER BY timestamp DESC LIMIT 1;
SELECT address, type FROM addresses WHERE id = 3239;

-- *** The Devious Delivery ***
SELECT id, from_address_id, contents FROM packages WHERE contents LIKE '%duck%';
SELECT address_id FROM scans WHERE package_id = 5098 ORDER BY timestamp DESC LIMIT 1;
SELECT address, type FROM addresses WHERE id = 348;

-- *** The Forgotten Gift ***
SELECT
    p.contents,
    a.address AS holder,
    a.type
FROM packages p
JOIN scans s ON p.id = s.package_id
JOIN addresses a ON s.address_id = a.id
WHERE p.from_address_id = (SELECT id FROM addresses WHERE address = '109 Tileston Street')
  AND p.to_address_id = (SELECT id FROM addresses WHERE address = '728 Maple Place')
ORDER BY s.timestamp DESC
LIMIT 1;

