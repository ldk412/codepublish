-- @testpoint: Regress, Function, Filecache_Publication
-- @owner: wuxiaofeng 
-- 用例描述 14：验证分区表发布（更新失败）
-- 预期失败：分区表更新失败
UPDATE testpub_parted1 SET a = 1;