-- @testpoint: Regress, Function, BtreeIndex
-- @owner: ruanxiaodong
-- 测试B树索引的最小/最大键值检索，成功
SELECT b.*
FROM bt_name_heap b
WHERE b.seqno = '4500'::name;

-- 预期结果
--  seqno |   random   
-- -------+------------
--  4500  | 2080851358

DROP TABLE IF EXISTS bt_name_heap;