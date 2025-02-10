-- @testpoint: Regress, Function, Groupingsets
-- @owner: lijing3 
-- 创建临时表 gstest_empty，预期成功
DROP TABLE IF EXISTS gstest_empty;
CREATE TEMP TABLE gstest_empty (a INTEGER, b INTEGER, v INTEGER);