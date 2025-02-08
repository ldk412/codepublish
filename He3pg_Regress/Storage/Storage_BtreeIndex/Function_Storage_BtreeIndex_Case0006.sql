-- @testpoint: Regress, Function, BtreeIndex
-- @owner: ruanxiaodong
-- 测试B树索引的最小/最大键值检索，成功
SELECT b.*
FROM bt_name_heap b
WHERE b.seqno >= '9999'::name;

-- 预期输出
--  seqno |   random   
-- -------+------------
--  9999  | 1227676208