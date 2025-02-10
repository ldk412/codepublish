-- @owner chenyingrui
-- @testpoint: 无效边界值测试，合理报错ERROR: date/time field value out of range: "9999-12-32 23:59:59.999999"

drop table if exists test_timestamp27;
create table test_timestamp27 (name timestamp);
insert into test_timestamp27 values (to_timestamp('9999-12-32 23:59:59.999999','yyyy-mm-dd hh24:mi:ss.ff'));
select * from test_timestamp27;
drop table if exists test_timestamp27;