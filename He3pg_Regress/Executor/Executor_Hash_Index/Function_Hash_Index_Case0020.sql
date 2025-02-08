-- @testpoint: Regress, Function, Hash_Index
-- @owner: lijing3 
-- 更新 hash_f8_heap 表，预期成功
UPDATE hash_f8_heap
   SET seqno = 20000
   WHERE hash_f8_heap.random = '488912369'::float8;

-- 查询更新后的结果，预期成功
SELECT h.seqno AS f20000
   FROM hash_f8_heap h
   WHERE h.random = '488912369'::float8;