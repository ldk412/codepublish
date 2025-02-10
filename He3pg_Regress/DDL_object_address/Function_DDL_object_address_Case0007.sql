-- @testpoint: Regress, Function, DDL_object_address
-- @owner:jiamin
-- 前置：检查资源是否存在，如存在则清理资源，预期成功
DROP TABLE if exists addr_nsp.parttable;
DROP SCHEMA if exists addr_nsp CASCADE;
-- 创建模式，成功
CREATE SCHEMA addr_nsp;

-- 创建分区表，成功
CREATE TABLE addr_nsp.parttable (
	a int PRIMARY KEY
) PARTITION BY RANGE (a);

--清理资源，成功
DROP TABLE  addr_nsp.parttable;
DROP SCHEMA addr_nsp CASCADE;