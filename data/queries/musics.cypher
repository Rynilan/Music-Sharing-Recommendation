/*
 * Music {
 	title: string,
	duration: int (segundos)
 * }
 */
create constraint music_title_is_unique
if not exists
for (m:Music) 
require m.title
is unique;

create constraint music_title_must_exist
if not exists
for (m:Music)
require m.title
is not null;

load csv with headers from 'file:///musics.csv' as row
call {
	with row
	merge (m:Music {title: row.track_name})
	on create set m.duration = case when row.duration_ms is null
		then 0
		else toFloat(row.duration_ms) / 1000
	end
} in transactions of 300 rows;
