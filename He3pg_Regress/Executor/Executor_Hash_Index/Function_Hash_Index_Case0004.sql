-- @testpoint: Regress, Function, Hash_Index
-- @owner: lijing3
-- 查询 hash_i4_heap 表，预期成功
DELETE FROM hash_i4_heap;
INSERT INTO hash_i4_heap (seqno, random) VALUES(1, 843938989),(2, 66766766),(3, 1505703298),(4, 7777777),(5, 1351610853),
(6, 1111111122),(7, 444705537),(8, 88888888);
SELECT * FROM hash_i4_heap
   WHERE hash_i4_heap.random = 843938989;
