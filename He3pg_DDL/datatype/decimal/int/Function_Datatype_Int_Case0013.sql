-- @owner chenyingrui
-- @testpoint: 插入空值null

drop table if exists int13;
create table int13 (id dec,name int);
insert into int13 values (1,null);
select * from int13;
drop table int13;