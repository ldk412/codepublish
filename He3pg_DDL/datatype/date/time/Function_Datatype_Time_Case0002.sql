-- @owner chenyingrui
-- @testpoint: 输入边界值-上限

drop table if exists test_time02;
create table test_time02 (name time);
insert into test_time02 values ('23:59:59');
select * from test_time02;
drop table test_time02;