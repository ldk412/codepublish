

-- @testpoint: 创建角色，添加option选项，测试角色是否允许流复制或设置系统为备份模式

--step1:创建角色，添加replication;expect:成功
drop role if exists r_role_0016_1;
create role r_role_0016_1 with replication password 'xiaxia@123';

--step2:通过系统表查询是否为一个复制的角色;expect:成功
select rolname,rolreplication from pg_authid where rolname = 'r_role_0016_1';

--step3:创建角色，添加noauditadmin;expect:成功
drop role if exists r_role_0016_2;
create role r_role_0016_2 with noreplication password 'xiaxia@123';

--step4:通过系统表查询是否为一个复制的角色;expect:成功
select rolname,rolreplication from pg_authid where rolname = 'r_role_0016_2';

--step5:清理环境;expect:成功
drop role r_role_0016_1;
drop role r_role_0016_2;