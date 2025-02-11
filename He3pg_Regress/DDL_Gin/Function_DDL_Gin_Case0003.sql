-- @testpoint: Regress, Function, Storage_Gin
-- @owner: huangwei
-- 插入更多数据并验证 GIN 索引的快速更新，预期成功
INSERT INTO gin_test_tbl SELECT array[3, 1, g] FROM generate_series(1, 1000) g;
VACUUM gin_test_tbl; -- 清理表以刷新快速更新缓冲区
SELECT gin_clean_pending_list('gin_test_idx'); -- 验证没有更多记录需要刷新