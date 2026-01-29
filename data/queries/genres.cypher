/*
 * Genre {name: string}
 */

create constraint genre_name_must_exist
if not exists 
for (g:Genre)
require g.name
is not null;

create constraint genre_name_is_unique
if not exists 
for (g:Genre)
require g.name
is unique;

load csv with headers from 'file:///musics.csv' as row
call (row) {
	merge (gp:Genre {name: row.playlist_genre})
	merge (gs:Genre {name: row.playlist_subgenre})
} in transactions of 300 rows;
