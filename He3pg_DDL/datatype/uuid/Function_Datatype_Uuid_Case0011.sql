-- @owner chenyingrui
-- @testpoint: 插入空值null

drop table if exists test_uuid_11;
create table test_uuid_11 (id1 int,id2 uuid);
insert into test_uuid_11 values (1,null);
select * from test_uuid_11;
drop table test_uuid_11;