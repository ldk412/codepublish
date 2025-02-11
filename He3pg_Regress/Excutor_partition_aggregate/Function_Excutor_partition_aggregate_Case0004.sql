-- @testpoint: Regress, Function, Excutor_partition_aggregate
-- @owner: jikang 
-- 测试用例 4：插入数据

-- 插入数据，预期成功
INSERT INTO pagg_tab SELECT i % 20, i % 30, to_char(i % 12, 'FM0000'), i % 30 FROM generate_series(0, 2999) i;
ANALYZE pagg_tab;