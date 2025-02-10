-- @testpoint: Regress, Function, Subselect
-- @owner: zhangwenlin 
-- 测试 IN 使用 UniquePath 的查询，成功
DROP TABLE IF EXISTS numeric_table;
CREATE TEMP TABLE numeric_table (num_col numeric);
INSERT INTO numeric_table VALUES (1), (1.000000000000000000001), (2), (3);
DROP TABLE IF EXISTS float_table;
CREATE TEMP TABLE float_table (float_col float8);
INSERT INTO float_table VALUES (1), (2), (3);

SELECT * FROM float_table
  WHERE float_col IN (SELECT num_col FROM numeric_table);

SELECT * FROM numeric_table
  WHERE num_col IN (SELECT float_col FROM float_table);