-- @owner chenyingrui
-- @testpoint:从用户组中删除不存在的用户,合理报错ERROR: role "jim" does not exist

--创建用户组
drop group if exists test_group9;
create group test_group9 with  PASSWORD 'Xiaxia@123' SUPERUSER;

--删除不存在的用户,合理报错ERROR: role "jim" does not exist
ALTER GROUP test_group9 DROP USER jim;

--删除group
drop group test_group9;
