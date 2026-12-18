-- BSc in Data Science - Nov 2026
-- SQL and Databases / emlyon & HIT
-- Dr. Rodreck DAVID - Associate Professor, EMLYON BUSINESS SCHOOL

-- Practice 2 - Session 8

USE Chinook;

-- Exercise 1
-- QUERY 1: Explore PlaylistTrack

-- QUERY 2: Use the PlaylistTrack to find out the number of tracks per each playlist
-- Order from them largest to smallest number of tracks

-- QUERY 3: Show the number of tracks for each playlist that have more than 100 tracks.

-- QUERY 4: Show the number of tracks for each playlist with an even PlaylistId that have more than 100 tracks.
-- HINT: Use the modulo operator % to find even PlaylistIds
-- EXPLANATION: The modulo operator % returns the remainder of a division operation between two numbers

-- QUERY 5: Use INNER JOIN to join the tables PlaylistTrack and Playlist

-- QUERY 6: Use INNER JOIN to join the Table PlaylistTrack with the Table Playlist and return results without duplicate columns
-- To understand these tables, explore them first.

-- QUERY 7: Use INNER JOIN to join the Table Album and the Table Artist and return results without duplicate columns
-- This is for you to further practice what you have leanrt in Query 6.
-- To understand these tables, explore them first.


-- QUERY 8: Join table PlaylistTrack with Playlist without any column duplicate and using aliases in your code (AS)
-- Do further practice with the Artist and Album tables

-- QUERY 9: How many Tracks does each Playlist have? Show the name of the playlist in your result
-- Apply aliases to shorten your code.


-- Exercise 2: More JOINs

-- QUERY 10: Count the number of albums for each genre. 
-- Order the results by most to least popular genre.

-- QUERY 11: Show the same result and add the name of the genre.

-- QUERY 12: Count the number of playlists for each genre. 
-- Order the results by most to least popular genre.

-- QUERY 13: Test LEFT, RIGHT, INNER JOINS with Playlist and the result of QUERY 2 (as a sub-Query)
-- Can you interpret what is going on? If you can, write a comment about it below your query.

-- QUERY 14: Which playlist or playlists have no tracks? 

-- Query 15 Find other ways of achieving the results for Query 14 by checking the count of tracks in each playlist
