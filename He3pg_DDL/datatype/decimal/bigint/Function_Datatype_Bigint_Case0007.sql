-- @owner chenyingrui
-- @testpoint: 插入左边界范围值

drop table if exists bigint07;
create table bigint07 (name bigint);
insert into bigint07 values (-9223372036854775808);
select * from bigint07;
drop table bigint07;
