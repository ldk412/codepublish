-- @testpoint: Regress, Function, Hash_Index
-- @owner: lijing3 
-- 更新 hash_txt_heap 表，预期成功
UPDATE hash_txt_heap
   SET seqno = 20000
   WHERE hash_txt_heap.random = '959363399'::text;

-- 查询更新后的结果，预期成功
SELECT h.seqno AS t20000
   FROM hash_txt_heap h
   WHERE h.random = '959363399'::text;