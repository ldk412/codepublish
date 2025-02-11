-- @testpoint: Regress, Function, Storage_Gin
-- @owner: huangwei
-- 禁用快速更新并插入更多数据，预期成功
ALTER INDEX gin_test_idx SET (fastupdate = off);
INSERT INTO gin_test_tbl SELECT array[1, 2, g] FROM generate_series(1, 1000) g;
INSERT INTO gin_test_tbl SELECT array[1, 3, g] FROM generate_series(1, 1000) g;
DELETE FROM gin_test_tbl WHERE i @> array[2];
VACUUM gin_test_tbl; -- 清理表以释放空间