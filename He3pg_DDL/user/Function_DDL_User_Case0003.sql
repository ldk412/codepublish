-- @owner: zhangshuai3
-- @testpoint: 创建用户，SYSADMIN | NOSYSADMIN参数测试

--创建用户
drop user if exists test_user003;
create user test_user003 with password 'Tt@123456';
--查询用户，默认不是管理员用户
select rolname
from pg_authid
where rolname = 'test_user003';
--创建用户，指定为管理员用户
drop user if exists test_user003_bak;
CREATE ROLE test_user003_bak WITH LOGIN PASSWORD 'Tt@123456' SUPERUSER;

--查询用户
SELECT rolname, rolsuper
FROM pg_authid
WHERE rolname = 'test_user003_bak';

--删除用户
drop user if exists test_user003;
drop user if exists test_user003_bak;
