/*
 * User {
 * name: string,
 * mail: string,
 * birth: date,
 * gender: string,
 * country: string,
 * registered: date
 * }
 */

create constraint user_mail_is_unique
if not exists 
for (u:User)
require u.mail 
is unique;

create constraint user_mail_must_exist
if not exists 
for (u:User)
require u.mail 
is not null;

create constraint user_birth_must_exist
if not exists 
for (u:User)
require u.birth 
is not null;

load csv with headers from 'file:///users.csv' as user
call (user) {
	merge (u:User {
		name: user.name,
		gender: user.gender,
		mail: user.mail,
		country: user.country,
		birth: user.birth,
		registered: user.registered
	})
} in transactions of 300 rows;
