-- @owner chenyingrui
-- @testpoint: 插入空值null

drop table if exists integer13;
create table integer13 (id dec,name integer);
insert into integer13 values (1,null);
select * from integer13;
drop table integer13;