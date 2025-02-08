-- @testpoint: Regress, Function, Hash_Index
-- @owner: lijing3 
-- 更新 hash_name_heap 表，预期成功
UPDATE hash_name_heap
   SET seqno = 20000
   WHERE hash_name_heap.random = '7777777'::name;

-- 查询更新后的结果，预期返回零行
SELECT h.seqno AS emptyset
   FROM hash_name_heap h
   WHERE h.random = '7777777'::name;