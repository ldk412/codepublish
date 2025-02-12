-- @owner chenyingrui
-- @testpoint: 插入null

drop table if exists float14;
create table float14 (id int,name float);
insert into float14 values (1,null);
select * from float14;
drop table float14;