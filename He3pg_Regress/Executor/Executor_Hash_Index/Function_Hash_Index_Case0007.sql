-- @testpoint: Regress, Function, Hash_Index
-- @owner: lijing3
-- 查询 hash_name_heap 表，预期成功

SELECT * FROM hash_name_heap
   WHERE hash_name_heap.random = '7777777'::name