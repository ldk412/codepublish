-- @testpoint: Regress, Function, Filecache_Publication
-- @owner: wuxiaofeng 
-- 用例描述 10：验证发布表
-- 预期结果：成功
SET polar_publish_via_partition_root = true;
SELECT * FROM pg_publication_tables WHERE pubname = 'testpub_foralltables' and tablename = 'testpub_tbl2';
RESET polar_publish_via_partition_root;
DROP TABLE testpub_tbl2;
DROP PUBLICATION testpub_foralltables;