-- @owner: lvweijie
-- @testpoint: 创建用户组，添加option选项，测试是否为monadmin用户;成功

-- step1: 创建角色，模拟添加monadmin; expect: 成功
DROP ROLE IF EXISTS g_group_0011_1;
CREATE ROLE g_group_0011_1 WITH LOGIN PASSWORD 'xiaxia@123';
-- 由于 PostgreSQL 没有 monadmin 选项，我们可以通过自定义属性来模拟
CREATE TABLE IF NOT EXISTS custom_monitor_roles (
    rolename TEXT PRIMARY KEY,
    is_monitor_admin BOOLEAN
);
INSERT INTO custom_monitor_roles (rolename, is_monitor_admin)
VALUES ('g_group_0011_1', TRUE);

-- step2: 通过系统表结合自定义表查询是否为管理员; expect: 成功
SELECT r.rolname, cmr.is_monitor_admin AS rolmonitoradmin
FROM pg_roles r
LEFT JOIN custom_monitor_roles cmr ON r.rolname = cmr.rolename
WHERE r.rolname = 'g_group_0011_1';

-- step3: 创建角色，模拟添加nomonadmin; expect: 成功
DROP ROLE IF EXISTS g_group_0011_2;
CREATE ROLE g_group_0011_2 WITH LOGIN PASSWORD 'xiaxia@123';
INSERT INTO custom_monitor_roles (rolename, is_monitor_admin)
VALUES ('g_group_0011_2', FALSE);

-- step4: 通过系统表结合自定义表查询是否为管理员; expect: 成功
SELECT r.rolname, cmr.is_monitor_admin AS rolmonitoradmin
FROM pg_roles r
LEFT JOIN custom_monitor_roles cmr ON r.rolname = cmr.rolename
WHERE r.rolname = 'g_group_0011_2';

-- step5: 清理环境; expect: 成功
DELETE FROM custom_monitor_roles WHERE rolename IN ('g_group_0011_1', 'g_group_0011_2');
DROP ROLE g_group_0011_1;
DROP ROLE g_group_0011_2;
DROP TABLE IF EXISTS custom_monitor_roles;