-- @owner chenyingrui
-- @testpoint: 输入上下限--下限

drop table if exists test_timestamp03;
create table test_timestamp03 (name timestamp);
insert into test_timestamp03 values ('0001-01-01 11:22:33.456');
select * from test_timestamp03;
drop table if exists test_timestamp03;