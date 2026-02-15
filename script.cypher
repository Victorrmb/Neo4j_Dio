// CONSTRAINTS


CREATE CONSTRAINT user_id IF NOT EXISTS
FOR (u:User)
REQUIRE u.id IS UNIQUE;

CREATE CONSTRAINT movie_id IF NOT EXISTS
FOR (m:Movie)
REQUIRE m.id IS UNIQUE;

CREATE CONSTRAINT series_id IF NOT EXISTS
FOR (s:Series)
REQUIRE s.id IS UNIQUE;

CREATE CONSTRAINT actor_id IF NOT EXISTS
FOR (a:Actor)
REQUIRE a.id IS UNIQUE;

CREATE CONSTRAINT director_id IF NOT EXISTS
FOR (d:Director)
REQUIRE d.id IS UNIQUE;

CREATE CONSTRAINT genre_id IF NOT EXISTS
FOR (g:Genre)
REQUIRE g.id IS UNIQUE;


// =====================
// USERS (10)
// =====================

MERGE (u1:User {id: 1, name: "Victor"})
MERGE (u2:User {id: 2, name: "Ana"})
MERGE (u3:User {id: 3, name: "Carlos"})
MERGE (u4:User {id: 4, name: "Maria"})
MERGE (u5:User {id: 5, name: "João"})
MERGE (u6:User {id: 6, name: "Lucas"})
MERGE (u7:User {id: 7, name: "Fernanda"})
MERGE (u8:User {id: 8, name: "Bruno"})
MERGE (u9:User {id: 9, name: "Juliana"})
MERGE (u10:User {id: 10, name: "Rafael"});


// =====================
// MOVIES (10)
// =====================

MERGE (m1:Movie {id: 101, title: "Inception", year: 2010})
MERGE (m2:Movie {id: 102, title: "The Matrix", year: 1999})
MERGE (m3:Movie {id: 103, title: "Interstellar", year: 2014})
MERGE (m4:Movie {id: 104, title: "Avatar", year: 2009})
MERGE (m5:Movie {id: 105, title: "Titanic", year: 1997})

MERGE (s1:Series {id: 201, title: "Breaking Bad"})
MERGE (s2:Series {id: 202, title: "Stranger Things"})
MERGE (s3:Series {id: 203, title: "Dark"})
MERGE (s4:Series {id: 204, title: "The Office"})
MERGE (s5:Series {id: 205, title: "Game of Thrones"});


// =====================
// GENRES
// =====================

MERGE (g1:Genre {id: 301, name: "Sci-Fi"})
MERGE (g2:Genre {id: 302, name: "Drama"})
MERGE (g3:Genre {id: 303, name: "Action"});


// =====================
// ACTORS
// =====================

MERGE (a1:Actor {id: 401, name: "Leonardo DiCaprio"})
MERGE (a2:Actor {id: 402, name: "Keanu Reeves"})
MERGE (a3:Actor {id: 403, name: "Matthew McConaughey"});


// =====================
// DIRECTORS
// =====================

MERGE (d1:Director {id: 501, name: "Christopher Nolan"})
MERGE (d2:Director {id: 502, name: "Wachowski Sisters"});


// =====================
// RELATIONSHIPS
// =====================

// WATCHED

MATCH (u:User {id: 1}), (m:Movie {id: 101})
MERGE (u)-[:WATCHED {rating: 5}]->(m);

MATCH (u:User {id: 2}), (m:Movie {id: 102})
MERGE (u)-[:WATCHED {rating: 4}]->(m);


// ACTED_IN

MATCH (a:Actor {id: 401}), (m:Movie {id: 101})
MERGE (a)-[:ACTED_IN]->(m);

MATCH (a:Actor {id: 402}), (m:Movie {id: 102})
MERGE (a)-[:ACTED_IN]->(m);


// DIRECTED

MATCH (d:Director {id: 501}), (m:Movie {id: 101})
MERGE (d)-[:DIRECTED]->(m);

MATCH (d:Director {id: 502}), (m:Movie {id: 102})
MERGE (d)-[:DIRECTED]->(m);


// IN_GENRE

MATCH (m:Movie {id: 101}), (g:Genre {id: 301})
MERGE (m)-[:IN_GENRE]->(g);

MATCH (m:Movie {id: 102}), (g:Genre {id: 301})
MERGE (m)-[:IN_GENRE]->(g);
