-- @owner chenyingrui
-- @testpoint: 输入无效数值--纯字母,合理报错ERROR: column "abc" does not exist

drop table if exists test_money10;
create table test_money10 (name money);
insert into test_money10 values (abc);
drop table test_money10;