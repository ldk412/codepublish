-- @testpoint: Regress, Function, Procedure_Publication
-- @owner: huangwei
-- 分离分区并更新
-- 预期结果：成功
ALTER TABLE testpub_parted DETACH PARTITION testpub_parted1;
-- works again, because parent's publication is no longer considered
UPDATE testpub_parted1 SET a = 1;