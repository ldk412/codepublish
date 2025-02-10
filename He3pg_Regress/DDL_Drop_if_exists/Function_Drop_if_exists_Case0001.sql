-- @testpoint: Regress, Function, Drop_if_exists
-- @owner: zhangtao 
-- 用例描述：测试DROP TABLE的IF EXISTS选项
-- 创建SCHEMA collate_tests;
DROP SCHEMA IF EXISTS collate_tests CASCADE;
CREATE SCHEMA collate_tests;
-- 设置搜索路径
SET search_path = collate_tests;

-- 尝试删除不存在的表，失败
DROP TABLE test_exists;

-- 尝试删除不存在的表，成功（
DROP TABLE IF EXISTS test_exists;  --fail

-- 创建表，成功
CREATE TABLE test_exists (a int, b text);