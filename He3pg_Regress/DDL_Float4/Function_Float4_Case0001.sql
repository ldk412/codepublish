-- @testpoint: Regress, Function, Float4
-- @owner: zhangtao

-- 创建SCHEMA collate_tests;
DROP SCHEMA IF EXISTS collate_tests CASCADE;
CREATE SCHEMA collate_tests;
-- 设置搜索路径
SET search_path = collate_tests;

-- 创建表 FLOAT4_TBL，成功
DROP TABLE IF EXISTS FLOAT4_TBL;
CREATE TABLE FLOAT4_TBL (f1 float4);