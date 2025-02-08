-- @testpoint: Regress, Function, Filecache_Publication
-- @owner: wuxiaofeng 
-- 用例描述 8：验证无法添加表到“FOR ALL TABLES”发布
-- 预期失败：无法添加表到“FOR ALL TABLES”发布
ALTER PUBLICATION testpub_foralltables ADD TABLE testpub_tbl2;
ALTER PUBLICATION testpub_foralltables DROP TABLE testpub_tbl2;
ALTER PUBLICATION testpub_foralltables SET TABLE pub_test.testpub_nopk;