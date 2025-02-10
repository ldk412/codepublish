-- @testpoint: Regress, Function, Varchar
-- @owner: zhangtao

-- 创建SCHEMA collate_tests;
DROP SCHEMA IF EXISTS collate_tests CASCADE;
CREATE SCHEMA collate_tests;
-- 设置搜索路径
SET search_path = collate_tests;



-- 创建表，成功
DROP TABLE IF EXISTS VARCHAR_TBL;
CREATE TABLE VARCHAR_TBL(f1 varchar(1));



