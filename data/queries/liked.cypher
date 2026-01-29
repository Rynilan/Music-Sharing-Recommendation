/*
 * (Music)<-[LIKED]-(User)
 */

load csv with headers from 'file:///relations.csv' as relation
call (relation) {
	with relation
	where relation.liked = '1'
	match (m:Music {title: relation.music_name})
	match (u:User {mail: relation.user_mail})
	merge (u)-[:LIKED]->(m)
} in transactions of 300 rows;
