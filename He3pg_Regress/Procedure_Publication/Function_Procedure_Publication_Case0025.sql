-- @testpoint: Regress, Function, Procedure_Publication
-- @owner: huangwei
-- 重置参数并清理
-- 预期结果：成功
--RESET polar_publish_via_partition_root;
DROP TABLE testpub_parted1;
DROP PUBLICATION testpub_forparted, testpub_forparted1;