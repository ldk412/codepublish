-- @testpoint: Regress, Function, Storage_Reloptions
-- @owner: huangwei
-- 验证 ALTER INDEX 修改空的存储参数列表，预期成功
CREATE INDEX reloptions_test_idx3 ON reloptions_test (s);
ALTER INDEX reloptions_test_idx3 SET (fillfactor=40);
SELECT reloptions FROM pg_class WHERE oid = 'reloptions_test_idx3'::regclass;
-- 清理测试数据，预期成功
DROP TABLE IF EXISTS reloptions_test;