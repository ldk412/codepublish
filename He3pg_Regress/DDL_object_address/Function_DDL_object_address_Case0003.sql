-- @testpoint: Regress, Function, DDL_object_address
-- @owner:jiamin
-- 前置：检查资源是否存在，如存在则清理资源，预期成功
DROP FOREIGN DATA WRAPPER if exists addr_fdw CASCADE;

-- 测试用例：创建外部数据包装器，成功
CREATE FOREIGN DATA WRAPPER addr_fdw;
--创建服务器，成功
CREATE SERVER addr_fserv FOREIGN DATA WRAPPER addr_fdw;

--清理资源，成功
DROP SERVER addr_fserv;
DROP FOREIGN DATA WRAPPER addr_fdw CASCADE;
