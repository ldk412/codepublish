-- @testpoint: Regress, Function, BtreeIndex
-- @owner: ruanxiaodong
-- 测试B树索引的最小/最大键值检索，成功

SELECT b.*
FROM bt_i4_heap b
WHERE b.seqno = 4500;

-- 预期返回
--  seqno |   random   
-- -------+------------
--   4500 | 2080851358

-- 清理环境
DROP TABLE IF EXISTS bt_i4_heap;