-- @owner chenyingrui
-- @testpoint: 结合日期函数，有效边界值测试--下限

drop table if exists test_timestamp02;
create table test_timestamp02 (name timestamp);
insert into test_timestamp02 values (to_timestamp('0001-01-01 00:00:00.000000','yyyy-mm-dd hh24:mi:ss.ff'));
select * from test_timestamp02;
drop table if exists test_timestamp02;