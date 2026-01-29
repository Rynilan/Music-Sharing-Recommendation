/*
Artist {
	name: string
}
 */

create constraint artist_name_is_unique
if not exists 
for (a:Artist)
require a.name 
is unique;

create constraint artist_name_must_exist
if not exists 
for (a:Artist)
require a.name 
is not null;

load csv with headers from 'file:///musics.csv' as row
call (row) {
	unwind split(row.track_artist, ',') as artists
	merge (a:Artist {name: trim(artists)})
} in transactions of 300 rows;
