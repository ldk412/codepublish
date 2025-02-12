-- @testpoint: Regress, Function, Rangefuncs
-- @owner: zhangtao
-- 创建SCHEMA collate_tests;
DROP SCHEMA IF EXISTS collate_tests CASCADE;
CREATE SCHEMA collate_tests;
-- 设置搜索路径
SET search_path = collate_tests;


-- 创建表 rngfunc2，成功
DROP TABLE IF EXISTS rngfunc2;
CREATE TABLE rngfunc2(rngfuncid INT, f2 INT);

