use mysqltirtha;
-- drop table if exists address;
-- create table address (
-- id int auto_increment primary key,
-- user_id int,
-- city varchar(50) ,
-- state varchar(50),
-- pincode int(10) not null,
-- constraint fk_user foreign key (user_id) references users(id) on delete cascade
-- );

-- insert into address (user_id , city,state, pincode) values
-- (1, 'Kolkata', 'West Bengal', 700001),
-- (2, 'Howrah', 'West Bengal', 711101),
-- (3, 'Durgapur', 'West Bengal', 713201),
-- (4, 'Asansol', 'West Bengal', 713301),
-- (5, 'Siliguri', 'West Bengal', 734001),
-- (6, 'Patna', 'Bihar', 800001),
-- (7, 'Gaya', 'Bihar', 823001),
-- (8, 'Ranchi', 'Jharkhand', 834001),
-- (9, 'Jamshedpur', 'Jharkhand', 831001),
-- (10, 'Bhubaneswar', 'Odisha', 751001);
-- delete from users where id=2;
-- select * from address;
-- select * from users;

-- Inner join 
-- select users.name , address.city ,address.id as address_id, address.state from users inner join address on users.id = address.user_id;
-- select users.name , address.state from users left join address on users.id = address.user_id;

-- Self join
-- update users set referred_id=1 where id in(4,9,11);

-- select 
-- a.id,
-- a.name as user_name,
-- b.name as referByname
-- from users a left join users b on a.referred_id=b.id;


-- leetcode 1495
select distinct b.title from Content b inner join TVProgram a on a.content_id=b.content_id where b.Kids_content='Y' and b.content_type='Movies' and a.program_date
between '2020-05-31' and '2020-06-30';