-- @owner chenyingrui
-- @testpoint: json数据类型转换至varchar

drop table if exists test_json_03;
create table test_json_03 (id json);
insert into test_json_03 values ('{"f1":1,"f2":true,"f3":"Hi"}');
--修改json类型为varchar2
alter table test_json_03 alter column id TYPE VARCHAR(200);
--查询字段信息是否修改成功
select format_type(a.atttypid,a.atttypmod) as type from pg_class as c,pg_attribute as a where c.relname = 'test_json_03' and a.attrelid = c.oid and a.attnum>0;
select * from test_json_03;

--清理环境
drop table test_json_03;