-- @testpoint: Regress, Function, Storage_Gin
-- @owner: huangwei
-- 测试 VACUUM 操作，预期成功
DELETE FROM gin_test_tbl WHERE i @> array[2];
VACUUM gin_test_tbl; -- 清理表以释放空间