-- @owner chenyingrui
-- @testpoint: 输入日期下限，如：0001-01-01

drop table if exists test_date02;
create table test_date02 (name date);
insert into test_date02 values ('0001-01-01');
select * from test_date02;
drop table test_date02;