-- @testpoint: Regress, Function, Hash_Index
-- @owner: lijing3 
-- 更新 hash_i4_heap 表，预期成功
UPDATE hash_i4_heap
   SET seqno = 20000
   WHERE hash_i4_heap.random = 1505703298;

-- 查询更新后的结果，预期成功
SELECT h.seqno AS i20000
   FROM hash_i4_heap h
   WHERE h.random = 1505703298;