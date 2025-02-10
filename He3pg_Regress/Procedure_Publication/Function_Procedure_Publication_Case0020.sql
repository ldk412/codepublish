-- @testpoint: Regress, Function, Procedure_Publication
-- @owner: huangwei
-- 验证 publication 表
-- 预期结果：成功
SELECT * FROM pg_publication_tables;
--      pubname      | schemaname |    tablename    
-- -------------------+------------+-----------------
--  testpub_forparted | public     | testpub_parted1
-- (1 row)