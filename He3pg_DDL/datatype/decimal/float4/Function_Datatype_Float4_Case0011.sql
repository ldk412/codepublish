-- @owner chenyingrui
-- @testpoint: 插入负整数

drop table if exists float4_11;
create table float4_11 (name float4);
insert into float4_11 values (-12122);
insert into float4_11 values (-99999999999);
select * from float4_11;
drop table float4_11;
