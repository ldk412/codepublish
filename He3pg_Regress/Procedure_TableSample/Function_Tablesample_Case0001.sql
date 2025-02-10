-- @testpoint: Regress, Function, Tablesample
-- @owner: zhangwenlin 
-- 创建表 test_tablesample，成功
DROP TABLE IF EXISTS test_tablesample;
CREATE TABLE test_tablesample (id int, name text) WITH (fillfactor=10);

-- 插入数据到 test_tablesample 表，成功
INSERT INTO test_tablesample
  SELECT i, repeat(i::text, 200) FROM generate_series(0, 9) s(i);