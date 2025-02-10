
-- @testpoint: 修改为其他数据类型为jsonb,不支持直接转化，合理报错
-- @owner: yuchen

--创建数据类型为其他数据类型的表,修改表的数据类型为jsonb
--char-->jsonb
drop table if exists tab127;
create table tab127(id int,name varchar,address char(50),number text);
insert into tab127 values(023,'Jack','{"age":20,"city":"xiamen"}',158237664);
alter table tab127 ALTER COLUMN address TYPE jsonb;

--varchar-->jsonb
alter table tab127 ALTER COLUMN name TYPE jsonb;

--text-->jsonb
alter table tab127 ALTER COLUMN number TYPE jsonb;

--int-->jsonb
alter table tab127 ALTER COLUMN id TYPE jsonb;
drop table if exists tab127;
