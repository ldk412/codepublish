-- @owner chenyingrui
-- @testpoint: json数据类型转换至char

drop table if exists test_json_04;
create table test_json_04 (id json);
--修改json字段类型为char
alter table test_json_04 alter column id type char(100);
--查询字段信息是否修改成功
select format_type(a.atttypid,a.atttypmod) as type from pg_class as c,pg_attribute as a where c.relname = 'test_json_04' and a.attrelid = c.oid and a.attnum>0;
--清理环境
drop table test_json_04;