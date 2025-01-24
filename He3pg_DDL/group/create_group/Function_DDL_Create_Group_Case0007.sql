-- @owner: lvweijie
-- @testpoint:创建用户组,指定RESOURCE POOL;成功

-- 假设这里模拟一个自定义的资源池表，实际 PostgreSQL 没有这个表
-- 创建一个自定义的资源池表
CREATE TABLE IF NOT EXISTS custom_resource_pool (
    respool_name TEXT PRIMARY KEY
);
-- 插入一个默认的资源池记录
INSERT INTO custom_resource_pool (respool_name) VALUES ('default_pool')
ON CONFLICT (respool_name) DO NOTHING;

-- 通过自定义表查询资源池名称
SELECT respool_name FROM custom_resource_pool;

-- 创建 role 替代 group
DROP ROLE IF EXISTS test_group9;
-- 创建角色时，模拟关联资源池（通过自定义配置）
CREATE ROLE test_group9 WITH LOGIN PASSWORD 'Xiaxia@123';
-- 模拟将角色与资源池关联，这里通过一个自定义表来实现
CREATE TABLE IF NOT EXISTS role_resource_pool (
    rolename TEXT PRIMARY KEY,
    respool_name TEXT,
    FOREIGN KEY (respool_name) REFERENCES custom_resource_pool(respool_name)
);
INSERT INTO role_resource_pool (rolename, respool_name)
VALUES ('test_group9', 'default_pool')
ON CONFLICT (rolename) DO UPDATE SET respool_name = EXCLUDED.respool_name;

-- 查看角色所关联的资源池
SELECT r.rolname, rrp.respool_name
FROM pg_roles r
LEFT JOIN role_resource_pool rrp ON r.rolname = rrp.rolename
WHERE r.rolname = 'test_group9';

-- 删除角色
DELETE FROM role_resource_pool WHERE rolename = 'test_group9';
DROP ROLE test_group9;

-- 可以选择删除自定义表（可选操作）
DROP TABLE IF EXISTS role_resource_pool;
DROP TABLE IF EXISTS custom_resource_pool;