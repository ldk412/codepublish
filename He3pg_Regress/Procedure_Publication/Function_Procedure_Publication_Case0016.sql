-- @testpoint: Regress, Function, Procedure_Publication
-- @owner: huangwei
-- 重置参数并删除表和 publication
-- 预期结果：成功
--RESET polar_publish_via_partition_root;
DROP TABLE testpub_tbl2;
DROP PUBLICATION testpub_foralltables;