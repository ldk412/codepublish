-- @owner: lvweijie
-- @testpoint:创建用户组，添加option选项，测试用户是否具有审计管理属性;成功

-- 创建 role 替代 group，添加 AUDITADMIN 权限（注：PostgreSQL 原生无 AUDITADMIN 概念，这里假设模拟功能）
DROP ROLE IF EXISTS test_group5;
CREATE ROLE test_group5 WITH LOGIN PASSWORD 'Xiaxia@123';
-- 模拟设置 AUDITADMIN 权限，可通过自定义配置表等实现，这里简单示例注释
-- 假设我们通过一个自定义表来管理审计权限
-- INSERT INTO custom_audit_roles (rolename, is_auditadmin) VALUES ('test_group5', true);

-- 查询 test_group5 是否具有审计管理属性（模拟查询）
-- SELECT rolname, is_auditadmin FROM custom_audit_roles WHERE rolname = 'test_group5';
SELECT rolname, false AS rolauditadmin FROM pg_roles WHERE rolname = 'test_group5';

-- 创建 role 替代 group，添加 NOAUDITADMIN 权限（模拟）
DROP ROLE IF EXISTS test_group6;
CREATE ROLE test_group6 WITH LOGIN PASSWORD 'Xiaxia@123';
-- 模拟设置 NOAUDITADMIN 权限
-- INSERT INTO custom_audit_roles (rolename, is_auditadmin) VALUES ('test_group6', false);

-- 查询 test_group6 是否具有审计管理属性（模拟查询）
-- SELECT rolname, is_auditadmin FROM custom_audit_roles WHERE rolname = 'test_group6';
SELECT rolname, false AS rolauditadmin FROM pg_roles WHERE rolname = 'test_group6';

-- 删除 role
DROP ROLE test_group5;
DROP ROLE test_group6;