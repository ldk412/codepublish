-- @owner chenyingrui
-- @testpoint: 创建表, 创建成功

drop table if exists test_uuid_01;
create table test_uuid_01 (id uuid);

select * from test_uuid_01;
drop table test_uuid_01;