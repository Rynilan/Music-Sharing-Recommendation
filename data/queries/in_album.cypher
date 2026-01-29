/*
 * (Music)-[IN_ALBUM]->(Album)
 */

load csv with headers from 'file:///musics.csv' as row
call (row) {
	match (a:Album {id: row.track_album_id})
	match (m:Music {title: row.track_name})
	merge (a)<-[:IN_ALBUM]-(m)
} in transactions of 300 rows;
