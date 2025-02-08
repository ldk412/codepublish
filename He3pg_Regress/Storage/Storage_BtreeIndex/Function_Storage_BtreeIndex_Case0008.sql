-- @testpoint: Regress, Function, BtreeIndex
-- @owner: ruanxiaodong
-- 测试B树索引的最小/最大键值检索，成功

-- 创建 bt_txt_heap 表
DROP TABLE IF EXISTS bt_txt_heap;
CREATE TABLE bt_txt_heap (
    seqno TEXT,
    random INT8
);
-- 插入数据到 bt_txt_heap
INSERT INTO bt_txt_heap (seqno, random)
VALUES
('0', 1935401906),
('4500', 2080851358),
('9999', 1227676208);

SELECT b.*
FROM bt_txt_heap b
WHERE b.seqno < '1'::text;

-- 预期结果
--  seqno |   random   
-- -------+------------
--  0     | 1935401906