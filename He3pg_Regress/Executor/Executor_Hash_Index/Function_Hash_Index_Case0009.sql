-- @testpoint: Regress, Function, Hash_Index
-- @owner: lijing3 
-- 查询 hash_txt_heap 表，预期成功
SELECT * FROM hash_txt_heap
   WHERE hash_txt_heap.random = '111111112222222233333333'::text;