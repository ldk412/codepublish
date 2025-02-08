-- @testpoint: Regress, Function, BtreeIndex
-- @owner: ruanxiaodong
-- 测试B树索引的最小/最大键值检索，成功

SELECT b.*
FROM bt_f8_heap b
WHERE b.seqno >= '9999'::float8;

-- 预期结果
--  seqno |   random   
-- -------+------------
--   9999 | 1227676208