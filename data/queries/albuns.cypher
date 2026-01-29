/*
 * Album {
 	id: string
	name: string
	}
 */

create constraint id_album_must_exist
if not exists 
for (a:Album)
require a.id
is not null;

create constraint id_album_is_unique
if not exists 
for (a:Album)
require a.id
is unique;

load csv with headers from 'file:///musics.csv' as row
call (row) {
	merge (a:Album {id: row.track_album_id})
	on create set a.name = row.track_album_name
} in transactions of 300 rows;
