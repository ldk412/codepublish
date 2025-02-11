-- @testpoint: Regress, Function, Storage_Gin
-- @owner: huangwei
-- 插入数据并验证 GIN 索引的快速更新，预期成功
INSERT INTO gin_test_tbl SELECT array[1, 2, g] FROM generate_series(1, 20000) g;
INSERT INTO gin_test_tbl SELECT array[1, 3, g] FROM generate_series(1, 1000) g;
SELECT gin_clean_pending_list('gin_test_idx') > 10 AS many; -- 验证是否有多条记录被刷新