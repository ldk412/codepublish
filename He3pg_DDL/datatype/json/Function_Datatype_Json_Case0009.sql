-- @owner chenyingrui
-- @testpoint: 插入空值-空字符串 合理报错ERROR: invalid input syntax for type json

drop table if exists test_json_09;
create table test_json_09 (id json);
insert into test_json_09 values ('');
drop table test_json_09;