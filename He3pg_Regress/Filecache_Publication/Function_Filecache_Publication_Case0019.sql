-- @testpoint: Regress, Function, Filecache_Publication
-- @owner: wuxiaofeng 
-- 用例描述 19：验证发布表（删除失败）
-- 预期失败：表不在发布中
ALTER PUBLICATION testpub_default DROP TABLE pub_test.testpub_nopk;