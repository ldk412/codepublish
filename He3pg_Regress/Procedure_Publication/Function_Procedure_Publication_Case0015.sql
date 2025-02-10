-- @testpoint: Regress, Function, Procedure_Publication
-- @owner: huangwei
-- 设置参数并验证 publication 表
-- 预期结果：成功
--SET polar_publish_via_partition_root = true;
SELECT * FROM pg_publication_tables WHERE pubname = 'testpub_foralltables' and tablename = 'testpub_tbl2';
--       pubname        | schemaname |  tablename   
-- ----------------------+------------+--------------
--  testpub_foralltables | public     | testpub_tbl2
-- (1 row)