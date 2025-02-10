-- @owner chenyingrui
-- @testpoint: 插入null值

drop table if exists float4_10;
create table float4_10 (id int,name float4);
insert into float4_10 values (1,null);
select * from float4_10;
drop table if exists float4_10;