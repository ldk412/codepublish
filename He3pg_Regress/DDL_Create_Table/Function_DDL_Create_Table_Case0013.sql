-- @testpoint: Regress, Function, DDL_Create_Table
-- @owner: huangwei
-- 使用预处理语句创建表
PREPARE select1 AS SELECT 1 as a;
CREATE TABLE as_select1 AS EXECUTE select1;
-- 预期失败：表已存在
CREATE TABLE as_select1 AS EXECUTE select1;
SELECT * FROM as_select1;
-- 预期成功：跳过已存在的表
CREATE TABLE IF NOT EXISTS as_select1 AS EXECUTE select1;
DROP TABLE as_select1;
DEALLOCATE select1;
DROP TABLE IF EXISTS test_tsvector;