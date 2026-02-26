with 'ilan@gmail.com' as mail 
match (user:User)-[userRelation]->(originalMusic:Music)
where 
	user.mail = mail and 
	type(userRelation) in ['LIKED', 'BOOKMARKED'] and 
	not (user)-[:DISLIKED]->(originalMusic)
match (originalGroup)<-[originalRelation]-(originalMusic)
where 
	(
		originalGroup:Genre or 
		originalGroup:Playlist
	) and
	type(originalRelation) <> 'DISLIKED'
match (analizedGroup)<-[analizedRelation]-(analizedMusic:Music)
where
	analizedGroup = originalGroup and  
    type(analizedRelation) <> 'DISLIKED' and 
	not (user)-[:DISLIKED]->(analizedMusic) and 
	originalMusic.title <> analizedMusic.title
return distinct analizedMusic;
