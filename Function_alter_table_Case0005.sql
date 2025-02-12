-- @testpoint: Regress, Function, alter_table
-- @owner: ruanxiaodong
-- 创建索引并修改索引统计信息
DROP INDEX IF EXISTS attmp_idx;
CREATE INDEX attmp_idx ON attmp (a, (d + e), b);
-- 修改索引统计信息，预期失败
-- ALTER INDEX attmp_idx ALTER COLUMN 0 SET STATISTICS 1000; -- 列号从 1 开始
ALTER INDEX attmp_idx ALTER COLUMN 1 SET STATISTICS 1000; -- 预期失败，不能修改非表达式列的统计信息
ALTER INDEX attmp_idx ALTER COLUMN 2 SET STATISTICS 1000;
-- ALTER INDEX attmp_idx ALTER COLUMN 3 SET STATISTICS 1000; -- 预期失败，不能修改非表达式列的统计信息
-- ALTER INDEX attmp_idx ALTER COLUMN 4 SET STATISTICS 1000; -- 预期失败，列号超出范围
ALTER INDEX attmp_idx ALTER COLUMN 2 SET STATISTICS -1;