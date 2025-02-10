-- @testpoint: Regress, Function, Storage_Index_Including
-- @owner: liangjingwen
-- 预期成功：测试 ALTER TABLE DROP COLUMN 对包含列索引的影响（包含列被删除）
-- 测试 ALTER TABLE DROP COLUMN 对包含列约束的影响
CREATE TABLE tbl (c1 int, c2 int, c3 int, c4 box, UNIQUE(c1, c2) INCLUDE(c3,c4));
SELECT indexdef FROM pg_indexes WHERE tablename = 'tbl' ORDER BY indexname;
-- 删除包含列后，约束被删除
ALTER TABLE tbl DROP COLUMN c3;
SELECT indexdef FROM pg_indexes WHERE tablename = 'tbl' ORDER BY indexname;
-- 删除键列后，约束被删除
ALTER TABLE tbl DROP COLUMN c1;
SELECT indexdef FROM pg_indexes WHERE tablename = 'tbl' ORDER BY indexname;
DROP TABLE tbl;