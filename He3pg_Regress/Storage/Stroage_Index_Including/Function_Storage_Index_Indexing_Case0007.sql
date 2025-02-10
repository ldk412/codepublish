-- @testpoint: Regress, Function, Storage_Index_Including
-- @owner: liangjingwen
-- 创建表并添加包含列的主键约束
CREATE TABLE tbl (c1 int, c2 int, c3 int, c4 box,
                  CONSTRAINT covering PRIMARY KEY(c1,c2) INCLUDE(c3,c4));
SELECT indexrelid::regclass, indnatts, indnkeyatts, indisunique, indisprimary, indkey, indclass FROM pg_index WHERE indrelid = 'tbl'::regclass::oid;
SELECT pg_get_constraintdef(oid), conname, conkey FROM pg_constraint WHERE conrelid = 'tbl'::regclass::oid;
-- 预期失败：重复键值违反唯一性约束
INSERT INTO tbl SELECT 1, 2, 3*x, box('4,4,4,4') FROM generate_series(1,10) AS x;
DROP TABLE tbl;