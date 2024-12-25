

-- @testpoint: 创建角色，指定RESOURCE POOL，修改角色的resource pool为未创建的resource pool时合理报错

--step1:通过系统表pg_resource_pool，查询resource pool名称;expect:成功
select respool_name from pg_resource_pool;

--step2:创建角色，指定resource pool;expect:成功
drop role if exists r_role_0018;
create role r_role_0018 with resource pool 'default_pool' password 'xiaxia@123';

--step3:查看角色所能够使用的resource pool;expect:成功
select rolname,rolrespool from pg_authid where rolname = 'r_role_0018';

--step4:修改角色的resource pool为未创建的resource pool;expect:合理报错
alter role r_role_0018 with resource pool 'default_pools';

--step5:清理环境;expect:成功
drop role r_role_0018;