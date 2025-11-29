/*
Tracks never sold ordered by artist’s name and track’s name
    - Track ID
    - Track name
    - Genre name
    - Artist name
*/
SELECT
    t.track_id,
    t.name AS track,
    g.name AS genre,
    a.name AS artist
FROM track t
LEFT JOIN genre g ON t.genre_id = g.genre_id
LEFT JOIN album al ON t.album_id = al.album_id
LEFT JOIN artist a ON a.artist_id = al.artist_id
LEFT JOIN invoice_line inv_l ON inv_l.track_id = t.track_id
WHERE inv_l.track_id IS NULL
ORDER BY artist NULLS FIRST, track;


/*
Top 10 tracks by revenue ordered by revenue in descending order and by artist name and by track name
    - Track ID
    - Track name
    - Artist name
*/
SELECT
	t.track_id,
	t.name AS track,
	ar.name AS artist,
	SUM(inv_l.unit_price * inv_l.quantity) AS revenue
FROM
	invoice_line inv_l
JOIN track t ON inv_l.track_id = t.track_id
JOIN album al ON t.album_id = al.album_id
JOIN artist ar ON al.artist_id = ar.artist_id
GROUP BY t.track_id, track, artist
ORDER BY revenue DESC, artist, track
LIMIT 10;

/*
Top 5 genres by revenue ordered by revenue in descending order and by genre name
    - Genre ID
    - Genre name
    - Revenue
*/
SELECT
    g.genre_id,
    g.name AS genre,
    SUM(inv_l.unit_price * inv_l.quantity) AS revenue
FROM invoice_line inv_l
JOIN track t   ON t.track_id   = inv_l.track_id
JOIN genre g   ON g.genre_id   = t.genre_id
GROUP BY g.genre_id, g.name
ORDER BY revenue DESC, g.name
LIMIT 5;


/*
Invoices having attribute “total” different from the total value computed from the
appropriate invoice lines
    - Invoice id
*/
SELECT
    i.invoice_id
FROM invoice i
LEFT JOIN (
    SELECT
        invoice_id,
        SUM(quantity * unit_price) AS computed_total
    FROM invoice_line
    GROUP BY invoice_id
) il ON il.invoice_id = i.invoice_id
WHERE i.total != il.computed_total
   OR il.computed_total IS NULL;

/*
Albums having tracks with different values of the unit price
    - Album id
    - Album name
*/
SELECT
    al.album_id AS "Album Id",
    al.title     AS "Album Name"
FROM album al
WHERE EXISTS (
    SELECT 1
    FROM track t
    WHERE t.album_id = al.album_id
    GROUP BY t.album_id
    HAVING MIN(t.unit_price) <> MAX(t.unit_price)
);
