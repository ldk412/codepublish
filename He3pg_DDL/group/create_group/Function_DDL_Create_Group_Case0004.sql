-- @owner chenyingrui
-- @testpoint:创建用户组，添加option选项，设置为非sysadmin用户;成功

--创建用户组，添加NOSYSADMIN
drop group if exists test_group2;
create group test_group2 with PASSWORD 'Xiaxia@123' nosuperuser ;
--通过系统表查询是否为管理员
select rolname,rolsuper from pg_authid where rolname = 'test_group2';
--删除group

drop group test_group2;