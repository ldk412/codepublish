-- @owner chenyingrui
-- @testpoint: 未含时区定义说明，边界值测试--上限

drop table if exists test_time24;
create table test_time24 (name time);
insert into test_time24 values ('23:59:59.999999');
select * from test_time24;
drop table if exists test_time24;