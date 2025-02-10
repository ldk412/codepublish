-- @owner chenyingrui
-- @testpoint: 未含时区定义说明，边界值测试--下限

drop table if exists test_time23;
create table test_time23 (name time);
insert into test_time23 values ('00:00:00.000000');
select * from test_time23;
drop table if exists test_time23;