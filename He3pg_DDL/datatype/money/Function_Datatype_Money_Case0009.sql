-- @owner chenyingrui
-- @testpoint: 输入无效数值--包含特殊字符,合理报错ERROR: syntax error at or near "$12"

drop table if exists test_money09;
create table test_money09 (name money);
insert into test_money09 values (12$12);

drop table test_money09;