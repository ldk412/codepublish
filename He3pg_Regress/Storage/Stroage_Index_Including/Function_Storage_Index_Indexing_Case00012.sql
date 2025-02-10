-- @testpoint: Regress, Function, Storage_Index_Including
-- @owner: liangjingwen
-- 测试 ALTER INDEX ALTER COLUMN SET STATISTICS
CREATE TABLE tbl (c1 int, c2 int);
CREATE INDEX tbl_idx ON tbl (c1, (c1+0)) INCLUDE (c2);
-- 预期失败：不能修改非表达式列的统计信息
ALTER INDEX tbl_idx ALTER COLUMN 1 SET STATISTICS 1000;
-- 预期成功：修改表达式列的统计信息
ALTER INDEX tbl_idx ALTER COLUMN 2 SET STATISTICS 1000;
-- 预期失败：不能修改包含列的统计信息
ALTER INDEX tbl_idx ALTER COLUMN 3 SET STATISTICS 1000;
-- 预期失败：列号超出范围
ALTER INDEX tbl_idx ALTER COLUMN 4 SET STATISTICS 1000;