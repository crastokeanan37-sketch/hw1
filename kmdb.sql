
DROP TABLE IF EXISTS studios;
DROP TABLE IF EXISTS movies;
DROP TABLE IF EXISTS movie_actors;
DROP TABLE IF EXISTS roles;
DROP TABLE IF EXISTS agents;
DROP TABLE IF EXISTS agentconnects;


CREATE TABLE studios (
    id INTEGER PRIMARY KEY AUTOINCREMENT, 
    Studio_Name Text
);

CREATE TABLE movies (
    id INTEGER PRIMARY KEY AUTOINCREMENT, 
    Studio_ID INTEGER,
    Movie_Name Text,
    MPAA_Rating Text,
    Release_Year Year, 
    Movie_Rating Text
);

CREATE TABLE movie_actors (
    id INTEGER PRIMARY KEY AUTOINCREMENT, 
    Actor_Name Text
);

CREATE TABLE roles (
    id INTEGER PRIMARY KEY AUTOINCREMENT, 
    movies_id INTEGER,
    movie_actors_ID Integer,
    Character_Name Text
);

CREATE TABLE agents (
    id INTEGER PRIMARY KEY AUTOINCREMENT, 
    agentname text
);

CREATE TABLE agentconnects (
    id INTEGER PRIMARY KEY AUTOINCREMENT, 
    agents_id INTEGER, 
    movie_actors_ID
    
);

Insert Into studios values (
    1, "Warner Bros"
);

Insert Into movies values
(1, "1", "Batman Begins", "PG13", "2005", "a"),(2, "1", "The Dark Knight", "PG13", "2008", "a"),(3, "1", "The Dark Knight Rises", "PG13", "2012", "a")
;

Insert Into movie_actors values
(1, "Christian Bale"),(2,"Gary Oldman"),(3,"Heath Ledger"),(4,"Michael Cane")
;

Insert Into roles values
(1, 1, 1, "Bruce Wayne"),(2, 1, 2,"Detective");(2, 1, 2,"Detective")

Insert Into agents values (
    1, "Agent1"
);

Insert Into agentconnects values (
    1, 1, 1
);

SELECT movies.Movie_Name, studios.Studio_Name
FROM movies
INNER JOIN studios ON movies.Studio_ID = studios.id;

SELECT agents.agentname, movie_actors.Actor_Name
FROM agentconnects
INNER JOIN agents ON agentconnects.agents_id = agents.id
INNER JOIN movie_actors ON agentconnects.movie_actors_id = movie_actors.id;

SELECT movies.Movie_Name, movie_actors.Actor_Name, roles.Character_Name
FROM roles
INNER JOIN movies ON roles.movies_id = movies.id
INNER JOIN movie_actors ON roles.movie_actors_ID = movie_actors.id;
















