

-- @testpoint: 创建角色，添加option选项，poladmin

--step1:创建角色，添加auditadmin;expect:成功
drop role if exists r_role_0014_1;
create role r_role_0014_1 with poladmin password 'xiaxia@123';

--step2:通过系统表查询是否为管理员;expect:成功
select rolname,rolpolicyadmin from pg_authid where rolname = 'r_role_0014_1';

--step3:创建角色，添加noauditadmin;expect:成功
drop role if exists r_role_0014_2;
create role r_role_0014_2 with nopoladmin password 'xiaxia@123';

--step4:通过系统表查询是否为管理员;expect:成功
select rolname,rolpolicyadmin from pg_authid where rolname = 'r_role_0014_2';

--step5:清理环境;expect:成功
drop role r_role_0014_1;
drop role r_role_0014_2;