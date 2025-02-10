-- @testpoint: Regress, Function, BtreeIndex
-- @owner: ruanxiaodong
-- 测试B树索引的最小/最大键值检索，成功

-- 创建 bt_f8_heap 表
DROP TABLE IF EXISTS bt_f8_heap;
CREATE TABLE bt_f8_heap (
    seqno FLOAT8,
    random INT8
);
-- 插入数据到 bt_f8_heap
INSERT INTO bt_f8_heap (seqno, random)
VALUES
(0::float8, 1935401906),
(4500::float8, 2080851358),
(9999::float8, 1227676208);

SELECT b.*
FROM bt_f8_heap b
WHERE b.seqno < '1'::float8;

-- 预期输出
--  seqno |   random   
-- -------+------------
--      0 | 1935401906