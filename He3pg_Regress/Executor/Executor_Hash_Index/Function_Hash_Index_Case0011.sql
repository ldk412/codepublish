-- @testpoint: Regress, Function, Hash_Index
-- @owner: lijing3 
-- 查询 hash_f8_heap 表，预期成功
SELECT * FROM hash_f8_heap
   WHERE hash_f8_heap.random = '88888888'::float8;