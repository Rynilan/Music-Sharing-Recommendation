/*
 * (Music)-[IN_PLAYLIST]->(Playlist)
 */

load csv with headers from 'file:///musics.csv' as row
call (row) {
	match (p:Playlist {id: row.playlist_id})
	match (m:Music {title: row.track_name})
	merge (p)<-[:IN_PLAYLIST]-(m)
} in transactions of 300 rows;
