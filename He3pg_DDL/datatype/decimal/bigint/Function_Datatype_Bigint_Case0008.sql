-- @owner chenyingrui
-- @testpoint: 插入超出左边界范围值，合理报错ERROR: bigint out of range

drop table if exists bigint08;
create table bigint08 (name bigint);
insert into bigint08 values (-9223372036854775809);
drop table bigint08;