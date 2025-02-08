-- @owner chenyingrui
-- @testpoint:修改用户组的名称, 修改前与修改后一致 合理报错

--创建用户组
drop group if exists test_group9;
create group test_group9 with PASSWORD 'Xiaxia@123' superuser;

--修改用户组的名称为test_group9 合理报错ERROR: role "test_group9" already exists
ALTER GROUP test_group9 RENAME TO test_group9;
select rolname from pg_authid where rolname = 'test_group9';

--删除用户组
drop group test_group9;