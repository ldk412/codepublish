-- @owner chenyingrui
-- @testpoint: json数据类型转换至date,合理报错ERROR: column "id" cannot be cast automatically to type date

drop table if exists test_json_06;
create table test_json_06 (id json);
insert into test_json_06 values ('{"f1":1,"f2":true,"f3":"Hi"}');

--修改json类型为date
alter table test_json_06 alter column id type date;
select * from test_json_06;
--清理环境
drop table test_json_06;