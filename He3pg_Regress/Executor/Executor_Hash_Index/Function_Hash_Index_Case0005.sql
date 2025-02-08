-- @testpoint: Regress, Function, Hash_Index
-- @owner: lijing3 
-- 查询 hash_i4_heap 表，预期成功
SELECT * FROM hash_i4_heap
   WHERE hash_i4_heap.random = 66766766;