-- @testpoint: Regress, Function, Hash_Index
-- @owner: lijing3 
-- 更新 hash_name_heap 表，预期成功
DELETE FROM hash_name_heap;
INSERT INTO hash_name_heap (seqno, random) VALUES
                                               (1, '843938989'),
                                               (2, '66766766'),
                                               (3, '1505703298'),
                                               (4, '7777777'),
                                               (5, '1351610853'),
                                               (6, '1111111122'),
                                               (7, '444705537'),
                                               (8, '88888888');
UPDATE hash_name_heap
   SET random = '88888888'::name
   WHERE hash_name_heap.seqno = 6543;

-- 查询更新后的结果，预期成功
SELECT h.seqno AS i6543, h.random AS c0_to_f
   FROM hash_name_heap h
   WHERE h.random = '88888888'::name;