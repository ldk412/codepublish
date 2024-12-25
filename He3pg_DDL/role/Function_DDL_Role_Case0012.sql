

-- @testpoint: 创建角色，添加option选项，测试是否为monadmin

--step1:创建角色，添加monadmin;expect:成功
drop role if exists r_role_0012_1;
create role r_role_0012_1 with monadmin password 'xiaxia@123';

--step2:通过系统表查询是否为管理员;expect:成功
select rolname,rolmonitoradmin from pg_authid where rolname = 'r_role_0012_1';

--step3:创建角色，添加nomonadmin;expect:成功
drop role if exists r_role_0012_2;
create role r_role_0012_2 with nomonadmin password 'xiaxia@123';

--step4:通过系统表查询是否为管理员;expect:成功
select rolname,rolmonitoradmin from pg_authid where rolname = 'r_role_0012_2';

--step5:清理环境;expect:成功
drop role r_role_0012_1;
drop role r_role_0012_2;