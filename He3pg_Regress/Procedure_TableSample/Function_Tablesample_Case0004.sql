-- @testpoint: Regress, Function, Tablesample
-- @owner: zhangwenlin 
-- 创建视图 test_tablesample_v1，成功
DROP view IF EXISTS test_tablesample_v1 CASCADE ;
CREATE VIEW test_tablesample_v1 AS
  SELECT id FROM test_tablesample TABLESAMPLE SYSTEM (10*2) REPEATABLE (2);

-- 创建视图 test_tablesample_v2，成功
DROP view IF EXISTS test_tablesample_v2 CASCADE ;
CREATE VIEW test_tablesample_v2 AS
  SELECT id FROM test_tablesample TABLESAMPLE SYSTEM (99);

-- 查看视图定义，成功
\d+ test_tablesample_v1
\d+ test_tablesample_v2