-- @testpoint: Regress, Function, Hash_Index
-- @owner: lijing3 
-- 创建表，预期成功
CREATE TABLE hash_split_heap (keycol INT);

-- 插入数据，预期成功
INSERT INTO hash_split_heap SELECT 1 FROM generate_series(1, 500) a;

-- 创建索引，预期成功
CREATE INDEX hash_split_index ON hash_split_heap USING HASH (keycol);

-- 插入更多数据，预期成功
INSERT INTO hash_split_heap SELECT 1 FROM generate_series(1, 5000) a;

-- 执行游标操作，预期成功
BEGIN;
SET enable_seqscan = OFF;
SET enable_bitmapscan = OFF;

DECLARE c CURSOR FOR SELECT * FROM hash_split_heap WHERE keycol = 1;
MOVE FORWARD ALL FROM c;
MOVE BACKWARD 10000 FROM c;
MOVE BACKWARD ALL FROM c;
CLOSE c;
END;

-- 删除数据，预期成功
DELETE FROM hash_split_heap WHERE keycol = 1;

-- 插入更多数据，预期成功
INSERT INTO hash_split_heap SELECT a/2 FROM generate_series(1, 25000) a;

-- 执行 VACUUM 操作，预期成功
VACUUM hash_split_heap;

-- 重建索引，预期成功
ALTER INDEX hash_split_index SET (fillfactor = 10);
REINDEX INDEX hash_split_index;

-- 清理表，预期成功
DROP TABLE hash_split_heap;