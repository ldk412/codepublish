-- @testpoint: Regress, Function, DDL_object_address
-- @owner:jiamin
-- 前置：检查资源是否存在，如存在则清理资源，预期成功
DROP USER MAPPING if exists FOR addr_user SERVER integer;
DROP SERVER  if exists "integer";
DROP FOREIGN DATA WRAPPER if exists addr_fdw;
DROP USER if exists addr_user;
-- 创建用户，成功
CREATE USER addr_user;
-- 创建外部数据包装器，成功
CREATE FOREIGN DATA WRAPPER addr_fdw;
-- 创建服务器，成功
CREATE SERVER "integer" FOREIGN DATA WRAPPER addr_fdw;

-- 测试用例：创建用户映射，成功
CREATE USER MAPPING FOR addr_user SERVER "integer";

--清理资源，成功
DROP USER MAPPING  FOR addr_user SERVER integer;
DROP SERVER "integer";
DROP FOREIGN DATA WRAPPER addr_fdw;
DROP USER addr_user;