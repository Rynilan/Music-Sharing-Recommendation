/*
 * (Playlist)-[IN_GENRE]->(Genre)
 */

load csv with headers from 'file:///musics.csv' as row
call (row) {
	match (gp:Genre {name: row.playlist_genre})
	match (gs:Genre {name: row.playlist_subgenre})
	match (p:Playlist {id: row.playlist_id})
	merge (gp)<-[:IN_GENRE]-(p)-[:IN_GENRE]->(gs)
} in transactions of 300 rows;
