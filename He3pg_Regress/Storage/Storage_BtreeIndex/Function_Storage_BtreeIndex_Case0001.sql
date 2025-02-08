-- @testpoint: Regress, Function, BtreeIndex
-- @owner: ruanxiaodong
-- 测试B树索引的最小/最大键值检索，预期成功
-- 创建表
DROP TABLE IF EXISTS bt_i4_heap;
CREATE TABLE bt_i4_heap (
    seqno INT4,
    random INT8
);

-- 插入示例数据
INSERT INTO bt_i4_heap (seqno, random)
VALUES
(0, 1935401906),
(4500, 2080851358),
(9999, 1227676208);

-- 创建 B-tree 索引
CREATE INDEX idx_bt_i4_heap ON bt_i4_heap (seqno);

-- 测试B树索引的最小/最大键值检索
SELECT b.*
FROM bt_i4_heap b
WHERE b.seqno < 1;

-- 返回结果
--  seqno |   random   
-- -------+------------
--      0 | 1935401906