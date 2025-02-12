-- @testpoint: Regress, Function, DDL_Create_Table
-- @owner: huangwei
-- 创建表并测试错误
-- 预期失败：未知类型
CREATE TABLE unknowntab (
	u unknown    -- fail
);
-- 预期失败：未知类型
CREATE TYPE unknown_comptype AS (
	u unknown    -- fail
);