-- @testpoint: Regress, Function, DDL_object_address
-- @owner:jiamin

-- 前置：检查资源是否存在，如存在则清理资源，预期成功
DROP TYPE if exists addr_nsp.gencomptype;
DROP SCHEMA if exists addr_nsp CASCADE;
-- 创建模式，成功
CREATE SCHEMA addr_nsp;


-- 测试用例：创建组合类型，成功
CREATE TYPE addr_nsp.gencomptype AS (a int);

--清理资源，成功
DROP TYPE addr_nsp.gencomptype;
DROP SCHEMA addr_nsp CASCADE;