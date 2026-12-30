SELECT * FROM holders;
SELECT * FROM owners;
SELECT * FROM assets;
SELECT * FROM claims;

SELECT status, COUNT(*), SUM(amount) AS amount
FROM assets
GROUP BY status
ORDER BY amount ;

SELECT LOWER(TRIM(status)), COUNT(*), SUM(amount) AS amount
FROM assets
GROUP BY status
ORDER BY amount DESC;

UPDATE assets SET status = lower(TRIM(status))
WHERE asset_id > 0;

UPDATE owners SET full_name = trim(full_name)
WHERE owner_id > 0;

SELECT status, owner_id, holder_id
FROM assets
WHERE status = 'unclaimed'
;

SELECT status, COUNT(*), SUM(amount) as amount
FROM assets
GROUP BY status
ORDER BY amount DESC;

SELECT full_name, holder_name, amount
FROM assets a
	JOIN owners o
    ON a.owner_id = o.owner_id
    JOIN holders h
    ON a.holder_id = h.holder_id
ORDER BY amount DESC
    ;

-- UNCLAIMED ASSETS PER COUNTY
SELECT o.county, SUM(amount) AS total
FROM assets a
JOIN owners o
	ON a.owner_id = o.owner_id
WHERE status = 'unclaimed'
GROUP BY county
ORDER BY total DESC;

SELECT *
FROM assets
;


































