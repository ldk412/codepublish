-- @testpoint: Regress, Function, Hash_Index
-- @owner: lijing3 
-- 查询 hash_f8_heap 表，预期成功，这个表将包含两个字段：seqno 和 random，其中 random 字段将用于创建哈希索引，其数据类型为 float8
DELETE FROM hash_f8_heap;
INSERT INTO hash_f8_heap (seqno, random) VALUES
                                             (1, 843938989.0),
                                             (2, 66766766.0),
                                             (3, 1505703298.0),
                                             (4, 7777777.0),
                                             (5, 1351610853.0),
                                             (6, 111111112222222233333333.0),
                                             (7, 444705537.0),
                                             (8, 88888888.0);
SELECT * FROM hash_f8_heap
   WHERE hash_f8_heap.random = '444705537'::float8;