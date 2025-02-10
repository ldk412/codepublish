-- @owner chenyingrui
-- @testpoint: 插入空值-null

drop table if exists test_json_08;
create table test_json_08 (id json);
insert into test_json_08 values (null);

drop table test_json_08;