-- @testpoint: Regress, Function, DDL_Domain
-- @owner: lidiankun

--测试用例90: 清理测试环境
--Step 1:
DROP TABLE IF EXISTS date_tbl;
--Step 2:
DROP TABLE IF EXISTS dcomptable;
--Step 3:
DROP TABLE IF EXISTS thethings;
--Step 4:
DROP TYPE IF EXISTS comptype CASCADE;
--Step 5:
DROP TYPE IF EXISTS dcomptype CASCADE;
--Step 6:
DROP TYPE IF EXISTS things CASCADE;


