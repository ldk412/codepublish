-- @testpoint: Regress, Function, DDL_Create_Table
-- @owner: huangwei
-- 创建表并测试其他错误
CREATE TABLE IF NOT EXISTS test_tsvector(
	t text,
	a tsvector
);
-- 预期失败：表已存在
CREATE TABLE IF NOT EXISTS test_tsvector(
	t text
);
-- 预期失败：参数不识别？
-- 实际上：relation "test_tsvector" already exists, skipping
-- ERROR: unrecognized parameter "Fillfactor"
CREATE TABLE tas_case WITH ("Fillfactor" = 10) AS SELECT 1 a;
-- 预期失败：ERROR: unrecognized parameter "Oids"
CREATE TABLE tas_case (a text) WITH ("Oids" = true);