/*
 * (Music)<-[DISLIKED]-(User)
 */

load csv with headers from 'file:///relations.csv' as relation
call (relation) {
	with relation
	where relation.disliked = '1'
	match (m:Music {title: relation.music_name})
	match (u:User {mail: relation.user_mail})
	merge (u)-[:DISLIKED]->(m)
} in transactions of 300 rows;
