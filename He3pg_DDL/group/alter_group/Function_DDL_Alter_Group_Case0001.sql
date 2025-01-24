-- @owner chenyingrui
-- @testpoint:向用户组中添加不存在用户
--创建用户组
drop group if exists test_group9;
create group test_group9 with PASSWORD 'Xiaxia@123' SUPERUSER;
--向用户组中添加用户，用户不存在，合理报错ERROR: role "lche" does not exist
drop user if exists lche;
drop user if exists jim;
ALTER GROUP test_group9 ADD USER lche, jim;

--删除group
drop group test_group9;
