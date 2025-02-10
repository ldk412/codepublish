
-- @testpoint: 数据类型jsonb修改为其他数据类型,部分不支持直接转化的数据类型，合理报错
-- @owner: yuchen

--创建数据类型为jsonb的表,修改表的数据类型jsonb为其他数据类型
--char(100)
drop table if exists tab1261;
create table tab1261(id int,name varchar,message jsonb);
insert into tab1261 values(023,'Jack','{"age":20,"city":"xiamen"}');
alter table tab1261 alter column message type char(100) USING message::char(100);
drop table if exists tab1261;

--varchar(100)
drop table if exists tab1262;
create table tab1262(id int,name varchar,message jsonb);
insert into tab1262 values(001,'Jane','{"age":18,"city":"xianyang"}');
alter table tab1262 ALTER COLUMN message TYPE varchar(100);
drop table if exists tab1262;

--text
drop table if exists tab1263;
create table tab1263(id int,name varchar,message jsonb);
insert into tab1263 values(012,'Joy','{"age":19,"city":"qingdao"}');
alter table tab1263  ALTER COLUMN message TYPE text;
drop table if exists tab1263;

--int，合理报错
drop table if exists tab1264;
create table tab1264(id int,name varchar,message jsonb);
insert into tab1264 values(035,'Jim','{"age":21,"city":"shanghai"}');
alter table tab1264 ALTER COLUMN message TYPE int;
drop table if exists tab1264;
