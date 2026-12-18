-- BSc in Data Science - Nov 2026
-- SQL and Databases / emlyon & HIT
-- Dr. Rodreck DAVID - Associate Professor, EMLYON BUSINESS SCHOOL

-- Practice 2 - Session 8

USE movies;

-- Exercise 1
-- QUERY 1: Explore PlaylistTrack
-- Add track names and their composers to this table

SELECT *
FROM Chinook.PlaylistTrack;

SELECT PT.TrackId, PT.PlaylistId, TR.Name, TR.Composer
FROM PlaylistTrack PT LEFT JOIN Track TR ON PT.TrackId = TR.TrackId;

-- QUERY 2: Use the PlaylistTrack to find out the number of tracks per each playlist
-- Order the results from the largest to smallest number of tracks
-- If this data was from a music streaming platform, what insights do you get from the results?

SELECT PlaylistId, COUNT(TrackId) AS Nb_Track 
FROM PlaylistTrack
GROUP BY PlaylistId
ORDER BY Nb_Track DESC;

-- QUERY 3: Show the number of tracks for each playlist that have more than 213 tracks.
SELECT PlaylistId, COUNT(TrackId) as Nb_Playlist
FROM PlaylistTrack
GROUP BY PlaylistId
HAVING Nb_Playlist >213
ORDER BY Nb_Playlist DESC;

-- QUERY 4: Show the number of tracks for each playlist with an odd PlaylistId that have less than 50 tracks.
-- HINT: Use the modulo operator % to find even PlaylistIds
-- EXPLANATION: The modulo operator % returns the remainder of a division operation between two numbers
SELECT PlaylistId, COUNT(TrackId) AS Nb_Tracks
FROM PlaylistTrack
WHERE PlaylistId %2 != 0
GROUP BY PlaylistId
HAVING Nb_Tracks < 50
ORDER BY Nb_Tracks DESC;

-- It's possible to add the two conditions in the HAVING clause and remove the WHERE clause:
SELECT PlaylistId, COUNT(TrackId) AS Nb_Tracks
FROM PlaylistTrack
GROUP BY PlaylistId
HAVING PlaylistId %2 != 0 AND Nb_Tracks < 50
ORDER BY Nb_Tracks DESC;

USE Chinook;
-- QUERY 5: Use INNER JOIN to join the tables PlaylistTrack and Playlist
SELECT * 
FROM PlaylistTrack 
	INNER JOIN Playlist ON PlaylistTrack.PlaylistId = Playlist.PlaylistId;
    
-- QUERY 6: Use INNER JOIN to join the Table PlaylistTrack with the Table Playlist and return results without duplicate columns
-- To understand these tables, explore them first.
SELECT * FROM PlaylistTrack;
SELECT * FROM Playlist;

SELECT PlaylistTrack.PlaylistId, TrackId, Name
FROM PlaylistTrack INNER JOIN Playlist ON PlaylistTrack.PlaylistId = Playlist.PlaylistId;
/*Did you see what's going on? Your query first performs a JOIN to form a table
then retrieves the data you have asked for in the SELECT clause */

-- QUERY 7: Use INNER JOIN to join the Table Album and the Table Artist and return results without duplicate columns
-- This is for you to further practice what you have leanrt in Query 6.
-- To understand these tables, explore them first.
SELECT * FROM Album;
SELECT * FROM Artist;
SELECT A.AlbumId, Album.Title, Ar.Name -- <- (2) Select this
FROM Album AS A INNER JOIN Artist AS Ar ON A.ArtistId = Ar.ArtistId; -- <- (1) From this table
/*Again here, your query first performs a JOIN to form a table
then retrieves the data you have asked for in the SELECT clause 
Did you notice that you can shortern the query by using aliases?*/

-- QUERY 8: Join table PlaylistTrack with Playlist without any column duplicate and using aliases in your code (AS)
SELECT * FROM Playlist;
SELECT * FROM PlaylistTrack;
SELECT P.PlaylistId, Name, PT.TrackId
FROM Playlist AS P INNER JOIN PlaylistTrack AS PT ON P.PlaylistId=PT.PlaylistId ;
-- OR
SELECT PT.PlaylistId, TrackId, Name
FROM PlaylistTrack AS PT INNER JOIN Playlist AS P ON PT.PlaylistId = P.PlaylistId;
-- OTHER examples:
SELECT A.ArtistId, AlbumId, Title, name -- <- Retrieve this data 
FROM Album AS A INNER JOIN Artist AS Ar ON A.ArtistId = Ar.ArtistId; -- <- From this table

-- QUERY 9: How many Tracks does each Playlist have? Show the name of the playlist in your result
-- Apply aliases to shorten your code.

USE Chinook;
SELECT PT.PlaylistId, COUNT(TrackId) AS NbTrack, Name
FROM PlaylistTrack AS PT INNER JOIN Playlist AS P ON PT.PlaylistId = P.PlaylistId
GROUP BY PT.PlaylistId;

-- Exercise 2: More JOINs
-- QUERY 10: Count the number of albums for each genre. 
-- Order the results by most to least popular genre.
SELECT Track.GenreId, COUNT(DISTINCT AlbumId) AS NbAlbum
FROM Track
GROUP BY GenreId
ORDER BY NbAlbum DESC;

-- QUERY 11: Show the same result and add the name of the genre.
SELECT Track.GenreId, COUNT(DISTINCT AlbumId) AS NbAlbum, Genre.Name
FROM Track INNER JOIN Genre ON Track.GenreId = Genre.GenreId
GROUP BY Track.GenreId
ORDER BY NbAlbum DESC;

-- QUERY 12: Count the number of playlists for each genre. 
-- Order the results by most to least popular genre.
SELECT Track.GenreId, Genre.Name, COUNT(DISTINCT PlaylistId) AS NbPlaylist
FROM Track 
INNER JOIN Genre ON Track.GenreId = Genre.GenreId
INNER JOIN PlaylistTrack ON PlaylistTrack.TrackId = Track.TrackId
GROUP BY Track.GenreId
ORDER BY NbPlaylist DESC;

-- QUERY 13: Test LEFT, RIGHT, INNER JOINS with Playlist and the result of QUERY 2
-- Can you interpret what is going on? If you can, write a comment about it below your query.
SELECT * FROM Playlist LEFT JOIN 
	(SELECT PlaylistId, COUNT(TrackId) AS Nb_Track 
FROM PlaylistTrack
GROUP BY PlaylistId
ORDER BY Nb_Track DESC) AS Q2
ON Playlist.PlaylistId = Q2.PlaylistId;

-- QUERY 14: Which playlist or playlists have no tracks? 
SELECT Playlist.Name, Playlist.PlaylistId, PlaylistTrack.TrackId
FROM Playlist
LEFT JOIN PlaylistTrack
ON Playlist.PlaylistId = PlaylistTrack.PlaylistId
WHERE PlaylistTrack.TrackId IS NULL;

-- Query 15 Find other ways of achieving the results for Query 14 by checking the count of tracks in each playlist
SELECT Playlist.Name, Playlist.PlaylistId, COUNT(PlaylistTrack.TrackId) AS NbTrack
FROM Playlist LEFT JOIN PlaylistTrack
ON (Playlist.PlaylistId = PlaylistTrack.PlaylistId)
GROUP BY Playlist.PlaylistId
HAVING NbTrack = 0;


-- SELF JOIN Example using ChinookDb Customer Table which reveals relationships within a single dataset

USE Chinook;
SELECT 
    c.CustomerId AS ReferredCustomerId,
    c.FirstName AS ReferredFirstName,
    c.LastName AS ReferredLastName,
    r.CustomerId AS ReferrerId,
    r.FirstName AS ReferrerFirstName,
    r.LastName AS ReferrerLastName
FROM Customer c
JOIN Customer r
    ON c.SupportRepId = r.CustomerId;

SELECT  c.CustomerId, c.FirstName, c.LastName, g.name 
FROM Customer c
CROSS JOIN Genre g;


-- Write a query using SELF-JOIN to reveal employee reporting structure in the Employee table
SELECT *
FROM Employee;
SELECT
    e.EmployeeId,
    e.FirstName AS EmployeeName,
    e.LastName AS EmployeeSurname,
    e.Title AS EmployeeTitle,
    m.EmployeeId AS ManagerId,
    m.ReportsTo AS ManagerName,
    m.FirstName AS ManagerSurname,
    m.Title AS ManagerTitle
FROM Employee e
LEFT JOIN Employee m
    ON e.ReportsTo = m.EmployeeId
ORDER BY e.EmployeeId;



/*The last question: Show the country of origin for each Director and their Gross earnings rounded to 0 
-- Note that here, the intention was to demonstrate to use of the SELF JOIN - there are many solutions that can be 
used to answer this question, even without needing to use a SELF JOIN - for example by grouping the data */

USE movies;
SELECT 
       m1.country,
       m1.director_name,
    ROUND(SUM(m2.gross),0) AS total_gross
FROM metadata m1 -- m1 for metadata 1 (alias table 1)
JOIN metadata m2 -- m2 for metadata 1 (alias table 2)
    ON m1.director_name = m2.director_name
GROUP BY 
    m1.director_name,
    m1.country
ORDER BY
	m1.country;


-- Additional Queries

-- Category Subqueries, where [1pt]:
-- In this query you are expected to use one query in another query (Sub-query)
-- Using the ratings table, select the users that gave the maximum rating to the movie with movieId 160
-- Tip: First write a query to find the maximum rating for movieId 160, then use this query inside another query.
SELECT MAX(rating) AS Max_Rating
	FROM ratings 
    WHERE movieId = 160; -- Max rating of movieId 160

SELECT userId, rating 
	FROM ratings
	WHERE movieId = 160 AND rating = 
    (SELECT MAX(rating) AS Max_Rating FROM ratings WHERE movieId = 160);
    
    -- Category Joins, application [1pt]:
-- For each rating given in the ratings table, display the genre of the movie in the movies table. 
SELECT rt.movieId, rating, userId, genres
	FROM movies AS mv RIGHT JOIN ratings AS rt
	ON mv.movieId = rt.movieId; 
    
	
    -- Additional learning point: You can check whether there are movies that are not registered in the movies table.
SELECT rt.movieId, rating, userId, genres 
	FROM movies AS mv RIGHT JOIN ratings AS rt
	ON mv.movieId = rt.movieId
	WHERE genres IS NULL; -- There is no movie in the ratings table that is not registered in the movies table

-- Category Joins, advanced [2pts]:
-- Display all the tags of the top 5 most rated movies - showing one row per tag. 
-- Include all the movies even if no tag has been given. 
-- Is there a movie in this case (i.e., with no tags)?
-- Tip: Start by finding the 5 most rated movies, and use this as a sub-query to answer the later parts of the question

SELECT movieId, COUNT(rating) AS Nb_ratings 
FROM ratings 
GROUP BY movieId 
ORDER BY Nb_ratings DESC LIMIT 5; -- Top 5 most rated movies
    
SELECT movieId
FROM ratings
GROUP BY movieId
ORDER BY COUNT(rating) DESC
LIMIT 5;

SELECT most_rated.movieId, Nb_ratings, tag, userId, timestamp 
	FROM tags
    RIGHT JOIN 	(SELECT movieId, COUNT(rating) AS Nb_ratings FROM ratings 
		GROUP BY movieId ORDER BY Nb_ratings DESC LIMIT 5) AS most_rated
    ON tags.movieId = most_rated.movieId;

SELECT most_rated.movieId, Nb_ratings, tag, userId, timestamp 
	FROM tags 
    RIGHT JOIN (SELECT movieId, COUNT(rating) AS Nb_ratings FROM ratings 
		GROUP BY movieId ORDER BY Nb_ratings DESC LIMIT 5) AS most_rated
    ON tags.movieId = most_rated.movieId
    WHERE tag IS NULL;
-- Yes, the movie with Id 356 received 341 ratings and no tags!!
-- Out of interest, let's find out what this movie is
SELECT * FROM movies WHERE movieId = 356; 
-- It's the movie Forest Gump, from 1994.
