-- @owner chenyingrui
-- @testpoint: 插入格式错误的特殊字符,合理报错ERROR: invalid input syntax for type json

drop table if exists test_json_18;
create table test_json_18 (id json);
insert into test_json_18 values ('……（*');
drop table test_json_18;