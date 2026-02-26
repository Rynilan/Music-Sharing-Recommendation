match (user:User)-[userRelation]->(music:Music)
where type(userRelation) in ['LIKED', 'BOOKMARKED']
with music, count(userRelation) as preferredScore
return music 
order by preferredScore desc;
