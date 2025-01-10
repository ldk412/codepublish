
-- @testpoint: 创建用户组，添加option选项，测试是否为monadmin用户

--step1:创建用户组，添加monadmin;expect:成功
drop group if exists g_group_0011_1;
create group g_group_0011_1 with monadmin password 'xiaxia@123';

--step2:通过系统表查询是否为管理员;expect:成功
select rolname,rolmonitoradmin from pg_authid where rolname = 'g_group_0011_1';

--step3:创建用户组，添加nomonadmin;expect:成功
drop group if exists g_group_0011_2;
create group g_group_0011_2 with nomonadmin password 'xiaxia@123';

--step4:通过系统表查询是否为管理员;expect:成功
select rolname,rolmonitoradmin from pg_authid where rolname = 'g_group_0011_2';

--step5:清理环境;expect:成功
drop group g_group_0011_1;
drop group g_group_0011_2;