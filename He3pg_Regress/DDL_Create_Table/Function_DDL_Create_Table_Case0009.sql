-- @testpoint: Regress, Function, DDL_Create_Table
-- @owner: huangwei
-- 创建未记录表
CREATE UNLOGGED TABLE unlogged1 (a int primary key);			-- OK
-- 预期成功：未记录表转换为记录表
CREATE TEMPORARY TABLE unlogged2 (a int primary key);			-- OK
SELECT relname, relkind, relpersistence FROM pg_class WHERE relname ~ '^unlogged\d' ORDER BY relname;
