Select * from album;
Select title from album;

Select * from album where title like 'L%' ;
Select * from album where title like '%L' ;
Select * from album where title like '%L%' ;

Select Distinct  artist_id from album;
Select Distinct  album_id from album;

SELECT COUNT(*) FROM album;
SELECT COUNT(DISTINCT artist_id ) FROM album;

SELECT DISTINCT artist_id FROM album ORDER BY artist_id ;    -- Default -> Ascending
SELECT DISTINCT artist_id FROM album ORDER BY artist_id ASC ;
SELECT DISTINCT artist_id FROM album ORDER BY artist_id DESC ;

SELECT artist_id FROM album ORDER BY artist_id ;
SELECT * FROM album ORDER BY artist_id ;

SELECT * FROM album ORDER BY title ;

SELECT artist_id, count(*) FROM album GROUP BY 	artist_id;

SELECT artist_id, count(*) FROM album GROUP BY 	artist_id ORDER BY artist_id;

SELECT artist_id AS id_artist FROM album ;

SELECT artist_id, count(*) FROM album GROUP BY 	artist_id ;
SELECT artist_id, count(*) FROM album WHERE artist_id<100  GROUP BY artist_id;
SELECT artist_id, count(*) FROM album WHERE artist_id<100  GROUP BY artist_id HAVING artist_id<10;

SELECT artist_id, COUNT( album_id)
FROM album 
GROUP  BY artist_id
HAVING COUNT(album_id)>5;


SELECT * 
FROM album 
WHERE artist_id IN (
      SELECT artist_id 
	  FROM artist 
	  WHERE name ILIKE 'L%')
ORDER BY artist_id;


CREATE VIEW  big_invoice AS
SELECT invoice_id,customer_id,total
FROM invoice 
WHERE total>20;

SELECT * FROM big_invoice;

SELECT * FROM pg_views 
WHERE viewname = 'big_invoice';




