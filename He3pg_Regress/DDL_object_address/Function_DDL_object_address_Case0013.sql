-- @testpoint: Regress, Function, DDL_object_address
-- @owner:jiamin
-- 前置：检查资源是否存在，如存在则清理资源，预期成功
DROP AGGREGATE if exists addr_nsp.genaggr(int4);
DROP SCHEMA if exists addr_nsp CASCADE;
-- 创建模式，成功
CREATE SCHEMA addr_nsp;

-- 测试用例：创建聚合函数，成功
CREATE AGGREGATE addr_nsp.genaggr(int4) (sfunc = int4pl, stype = int4);

--清理资源，成功
DROP AGGREGATE addr_nsp.genaggr(int4);
DROP SCHEMA addr_nsp CASCADE;