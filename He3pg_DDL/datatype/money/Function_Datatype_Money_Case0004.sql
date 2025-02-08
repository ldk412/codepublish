-- @owner chenyingrui
-- @testpoint: 插入负浮点数值

drop table if exists test_money04;
create table test_money04 (name money);
insert into test_money04 values (-123.123);
select * from test_money04;
drop table test_money04;