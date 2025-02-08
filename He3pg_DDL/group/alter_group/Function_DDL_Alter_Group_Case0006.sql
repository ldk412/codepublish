-- @owner chenyingrui
-- @testpoint:向用户组中依次添加两个用户

--创建用户组
drop group if exists test_group9;
create group test_group9 with PASSWORD 'Xiaxia@123' SUPERUSER;

--创建用户
drop user if exists lche;
create user lche PASSWORD 'Xiaxia@123';

--向用户组中添加用户:添加成功
ALTER GROUP test_group9 ADD USER lche;
--查询系统表PG_AUTH_MEMBERS,之间的成员关系(1个成员)
select count(*) from PG_AUTH_MEMBERS where roleid = (select oid from pg_authid where rolname = 'test_group9') and member in(select oid from pg_authid where rolname in('lche'));

--再次创建用户
drop user if exists jim;
create user jim PASSWORD 'Xiaxia@123';

--向用户组中再次添加用户:添加成功
ALTER GROUP test_group9 ADD USER jim;
--查询系统表PG_AUTH_MEMBERS,之间的成员关系(2个成员)
select count(*) from PG_AUTH_MEMBERS where roleid = (select oid from pg_authid where rolname = 'test_group9') and member in(select oid from pg_authid where rolname in('lche', 'jim'));

--删除group
drop group test_group9;
--删除用户
drop user lche;
drop user jim;