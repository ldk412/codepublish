
-- @testpoint: 不支持创建列类型为整数类型INT1,插入数据超过边界时合理报错
-- @owner: jikang
drop table if exists table_2;
create table table_2(a INT1);
drop table if exists table_2;
