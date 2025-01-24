-- @owner chenyingrui
-- @testpoint:创建用户组，添加option选项，设置为sysadmin用户;成功
--创建用户组，添加SYSADMIN
drop group if exists test_group1;
create group test_group1 with PASSWORD 'Xiaxia@123' SUPERUSER;
--通过系统表查询是否为管理员
select rolname, rolsuper from pg_authid where rolname = 'test_group1';

--删除group
drop group test_group1;
