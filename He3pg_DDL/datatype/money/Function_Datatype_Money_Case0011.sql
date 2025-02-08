-- @owner chenyingrui
-- @testpoint: 输入无效数值--空值,合理报错ERROR: syntax error at or near ")"

drop table if exists test_money11;
create table test_money11 (name money);
insert into test_money11 values ( );
drop table test_money11;