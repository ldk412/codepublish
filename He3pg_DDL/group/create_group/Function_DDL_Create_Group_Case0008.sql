-- @owner chenyingrui
-- @testpoint: 创建用户组,测试是否为具备登陆权限-不具备

--创建用户组,添加nologin;expect:成功
drop group if exists g_group_0011_2;
create group g_group_0011_2 with password 'xiaxia@123' nologin;
--通过系统表查询是否具备登陆权限;expect:成功
select rolname,rolcanlogin from pg_authid where rolname = 'g_group_0011_2';

--清理环境;expect:成功

drop group g_group_0011_2;