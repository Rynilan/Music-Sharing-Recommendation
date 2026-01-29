/*
 * (Music)-[CREATED_BY]->(Artist)
 */

load csv with headers from 'file:///musics.csv' as row
call (row) {
	unwind split(row.track_artist, ',') as artists
	match (a:Artist {name: trim(artists)})
	match (m:Music {title: row.track_name})
	merge (a)<-[:CREATED_BY]-(m)
} in transactions of 300 rows;
