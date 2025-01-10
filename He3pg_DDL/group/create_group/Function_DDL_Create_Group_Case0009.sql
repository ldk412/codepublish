
-- @testpoint: 创建用户组，添加option选项，测试是否为poladmin用户

--step1:创建用户组，添加poladmin;expect:成功
drop group if exists g_group_0012_1;
create group g_group_0012_1 with poladmin password 'xiaxia@123';

--step2:通过系统表查询是否为管理员;expect:成功
select rolname,rolpolicyadmin from pg_authid where rolname = 'g_group_0012_1';

--step3:创建用户组，添加nopoladmin;expect:成功
drop group if exists g_group_0012_2;
create group g_group_0012_2 with nopoladmin password 'xiaxia@123';

--step4:通过系统表查询是否为管理员;expect:成功
select rolname,rolpolicyadmin from pg_authid where rolname = 'g_group_0012_2';

--step5:清理环境;expect:成功
drop group g_group_0012_1;
drop group g_group_0012_2;