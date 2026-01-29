/*
 * Playlist {
	id: string;
	name: string
 }
 */
create constraint id_playlist_must_exist
if not exists 
for (p:Playlist)
require p.id
is not null;

create constraint id_playlist_is_unique
if not exists 
for (p:Playlist)
require p.id
is unique;

load csv with headers from 'file:///musics.csv' as row
call (row) {
	merge (p:Playlist {id: row.playlist_id})
	on create set p.name = row.playlist_name
} in transactions of 300 rows;
