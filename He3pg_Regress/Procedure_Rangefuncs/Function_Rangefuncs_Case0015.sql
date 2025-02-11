-- @testpoint: Regress, Function, Rangefuncs
-- @owner: zhangtao
-- 创建SCHEMA collate_tests;
DROP SCHEMA IF EXISTS collate_tests CASCADE;
CREATE SCHEMA collate_tests;
-- 设置搜索路径
SET search_path = collate_tests;


-- 创建表 rngfunc，成功
DROP TABLE IF EXISTS rngfunc;
CREATE TABLE rngfunc (rngfuncid int, rngfuncsubid int, rngfuncname text, primary key(rngfuncid,rngfuncsubid));

