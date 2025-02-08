-- @testpoint: Regress, Function, Hash_Index
-- @owner: lijing3 
-- 更新 hash_f8_heap 表，预期成功
UPDATE hash_f8_heap
   SET random = '-1234.1234'::float8
   WHERE hash_f8_heap.seqno = 8906;

-- 查询更新后的结果，预期成功
SELECT h.seqno AS i8096, h.random AS f1234_1234
   FROM hash_f8_heap h
   WHERE h.random = '-1234.1234'::float8;