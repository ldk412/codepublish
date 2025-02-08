-- @owner chenyingrui
-- @testpoint: 插入0值

drop table if exists test_money05;
create table test_money05 (name money);
insert into test_money05 values (0);
insert into test_money05 values (0);
insert into test_money05 values (0);
select * from test_money05;
drop table test_money05;