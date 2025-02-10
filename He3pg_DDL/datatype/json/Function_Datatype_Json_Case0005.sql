-- @owner chenyingrui
-- @testpoint: json数据类型转换至smallint,合理报错ERROR: column "id" cannot be cast automatically to type smallint

drop table if exists test_json_05;
create table test_json_05 (id json);
insert into test_json_05 values ('{"f1":1,"f2":true,"f3":"Hi"}');
--修改json类型为smallint
alter table test_json_05 alter column id type smallint;

select * from test_json_05;
--清理环境
drop table test_json_05;