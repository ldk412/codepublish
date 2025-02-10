-- @testpoint: Regress, Function, Procedure_Publication
-- @owner: huangwei
-- 测试更新分区表
-- 预期结果：失败
UPDATE testpub_parted1 SET a = 1;
-- ERROR:  cannot update table "testpub_parted1" because it does not have a replica identity and publishes updates
-- HINT:  To enable updating the table, set REPLICA IDENTITY using ALTER TABLE.