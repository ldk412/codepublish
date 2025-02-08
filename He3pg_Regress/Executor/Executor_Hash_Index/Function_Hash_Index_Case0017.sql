-- @testpoint: Regress, Function, Hash_Index
-- @owner: lijing3 
-- 更新 hash_txt_heap 表，预期成功
UPDATE hash_txt_heap
   SET random = '0123456789abcdefghijklmnop'::text
   WHERE hash_txt_heap.seqno = 4002;

-- 查询更新后的结果，预期成功
SELECT h.seqno AS i4002, h.random AS c0_to_p
   FROM hash_txt_heap h
   WHERE h.random = '0123456789abcdefghijklmnop'::text;