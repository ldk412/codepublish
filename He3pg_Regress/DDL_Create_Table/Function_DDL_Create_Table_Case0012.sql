-- @testpoint: Regress, Function, DDL_Create_Table
-- @owner: huangwei
-- 创建表并测试重复创建
CREATE TABLE as_select1 AS SELECT * FROM pg_class WHERE relkind = 'r';
-- 预期失败：表已存在
CREATE TABLE as_select1 AS SELECT * FROM pg_class WHERE relkind = 'r';
-- 预期成功：跳过已存在的表
CREATE TABLE IF NOT EXISTS as_select1 AS SELECT * FROM pg_class WHERE relkind = 'r';
DROP TABLE as_select1;