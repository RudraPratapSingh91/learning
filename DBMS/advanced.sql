SELECT 'Hello' || ' ' || 'World' AS greeting ;

     -- JOINS --
	 
--album(album_id,title,artist_id)
-- artist (artit_id,name)

SELECT 
     album.album_id,
	 album.title,
	 artist.name AS artiist_name
FROM album
INNER JOIN artist
ON album.artist_id = artist.artist_id ;

-- Left join --
-- Both query gives different  output
--(i)--
SELECT 
     album.album_id,
	 album.title,
	 artist.name AS artiist_name
FROM album
LEFT JOIN artist
ON album.artist_id = artist.artist_id ;

--(ii)--
SELECT 
     album.album_id,
	 album.title,
	 artist.name AS artiist_name
FROM artist
LEFT JOIN album
ON album.artist_id = artist.artist_id ;

    -- RIGHT JOIN--
-- Both query gives different  output
--(i)--
SELECT 
     album.album_id,
	 album.title,
	 artist.name AS artiist_name
FROM album
RIGHT JOIN artist
ON album.artist_id = artist.artist_id ;

--(ii)--
SELECT 
     album.album_id,
	 album.title,
	 artist.name AS artiist_name
FROM artist
RIGHT JOIN album
ON album.artist_id = artist.artist_id ;

-- FULL OUTER JOIN --

SELECT 
     album.album_id,
	 album.title,
	 artist.name AS artiist_name
FROM album
FULL OUTER JOIN artist
ON album.artist_id = artist.artist_id ;


SELECT * FROM customer;
