-- @owner chenyingrui
-- @testpoint: 插入字符串类型整数

drop table if exists bigint05;
create table bigint05 (name bigint);
insert into bigint05 values ('123');
insert into bigint05 values ('999999999');
insert into bigint05 values ('000000000000456');
select * from bigint05;
drop table bigint05;
