-- @testpoint: Regress, Function, DML_create_view
-- @owner: xuhaixia 
-- 创建模式 temp_view_test，成功
CREATE SCHEMA temp_view_test
    CREATE TABLE base_table (a int, id int)
    CREATE TABLE base_table2 (a int, id int);

-- 设置搜索路径，成功
SET search_path TO temp_view_test, public;

-- 创建临时表 temp_table，成功
CREATE TEMPORARY TABLE temp_table (a int, id int);

-- 创建视图 v1，成功（在 temp_view_test 模式中）
CREATE VIEW v1 AS SELECT * FROM base_table;

-- 创建视图 v1_temp，成功（在临时对象模式中）
CREATE VIEW v1_temp AS SELECT * FROM temp_table;
NOTICE:  view "v1_temp" will be a temporary view

-- 创建临时视图 v2_temp，成功
CREATE TEMP VIEW v2_temp AS SELECT * FROM base_table;
NOTICE:  view "v2_temp" will be a temporary view

-- 创建视图 temp_view_test.v2，成功（在 temp_view_test 模式中）
CREATE VIEW temp_view_test.v2 AS SELECT * FROM base_table;

-- 尝试创建视图 temp_view_test.v3_temp，失败（不能在非临时模式中创建临时关系）
-- 预期失败：不能在非临时模式中创建临时关系
CREATE VIEW temp_view_test.v3_temp AS SELECT * FROM temp_table;
NOTICE:  view "v3_temp" will be a temporary view
ERROR:  cannot create temporary relation in non-temporary schema

-- 尝试创建模式 test_view_schema 并创建临时视图 testview，失败（不能在非临时模式中创建临时关系）
-- 预期失败：不能在非临时模式中创建临时关系
CREATE SCHEMA test_view_schema
    CREATE TEMP VIEW testview AS SELECT 1;
ERROR:  cannot create temporary relation in non-temporary schema