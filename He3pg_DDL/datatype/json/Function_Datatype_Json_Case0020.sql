-- @owner chenyingrui
-- @testpoint: 创建本地临时表,插入数据

drop table if exists test_json_20;
create local temporary table test_json_20 (id json);
insert into test_json_20 values ('{"f1":1,"f2":true,"f3":"Hi"}');
select * from test_json_20;
drop table test_json_20;