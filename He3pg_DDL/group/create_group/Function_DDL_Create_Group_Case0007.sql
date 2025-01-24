-- @owner chenyingrui
-- @testpoint: 创建用户组,测试是否为具备登陆权限-具备

--step1:创建用户组,添加login;expect:成功
drop group if exists g_group_0011_1;
create group g_group_0011_1 with password 'xiaxia@123' login;

--step2:通过系统表查询是否具备登陆权限;expect:成功
select rolname,rolcanlogin from pg_authid where rolname = 'g_group_0011_1';


--step3:清理环境;expect:成功
drop group g_group_0011_1;