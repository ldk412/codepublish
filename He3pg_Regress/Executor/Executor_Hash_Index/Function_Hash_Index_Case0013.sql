-- @testpoint: Regress, Function, Hash_Index
-- @owner: lijing3
-- 更新 hash_i4_heap 表，预期成功
DELETE FROM hash_i4_heap;
INSERT INTO hash_i4_heap (seqno, random) VALUES(1, 843938989),(2, 66766766),(3, 1505703298),(4, 7777777),(5, 1351610853),
(6, 1111111122),(7, 444705537),(8, 88888888);
UPDATE hash_i4_heap
   SET random = 1
   WHERE hash_i4_heap.seqno = 1;

-- 查询更新后的结果，预期成功
SELECT h.seqno AS i1, h.random AS i1
   FROM hash_i4_heap h
   WHERE h.random = 1;