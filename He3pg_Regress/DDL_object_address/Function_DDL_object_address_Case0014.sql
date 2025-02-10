-- @testpoint: Regress, Function, DDL_object_address
-- @owner:jiamin

-- 前置：检查资源是否存在，如存在则清理资源，预期成功
DROP DOMAIN  if exists addr_nsp.gendomain;
DROP SCHEMA if exists addr_nsp CASCADE;
-- 创建模式，成功
CREATE SCHEMA addr_nsp;


-- 测试用例：创建域，成功
CREATE DOMAIN addr_nsp.gendomain AS int4 CONSTRAINT domconstr CHECK (value > 0);

--清理资源，成功
DROP DOMAIN addr_nsp.gendomain;
DROP SCHEMA addr_nsp CASCADE;