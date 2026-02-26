with 'ilan@gmail.com' as mail
match (user:User)-[userRelation]->(originalMusic:Music)
where 
	user.mail = mail and 
	type(userRelation) <> 'DISLIKED' and 
	not (user)-[:DISLIKED]->(originalMusic)
match (originalMusic)-[:CREATED_BY]->(artist:Artist)<-[:CREATED_BY]-(analizedMusic:Music)
where 
	analizedMusic.title <> originalMusic.title and 
	not (analizedMusic)<-[]-(user)
return distinct analizedMusic;
