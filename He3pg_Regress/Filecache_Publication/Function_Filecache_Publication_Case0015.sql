-- @testpoint: Regress, Function, Filecache_Publication
-- @owner: wuxiaofeng 
-- 用例描述 15：验证分区表发布（分区分离）
-- 预期结果：成功
ALTER TABLE testpub_parted DETACH PARTITION testpub_parted1;
UPDATE testpub_parted1 SET a = 1;
ALTER PUBLICATION testpub_forparted SET (publish = 'insert, update, delete, truncate');
SET polar_publish_via_partition_root = true;
\dRp+ testpub_forparted
SELECT * FROM pg_publication_tables;
RESET polar_publish_via_partition_root;
DROP TABLE testpub_parted1;
DROP PUBLICATION testpub_forparted, testpub_forparted1;