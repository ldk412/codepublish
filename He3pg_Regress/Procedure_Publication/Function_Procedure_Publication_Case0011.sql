-- @testpoint: Regress, Function, Procedure_Publication
-- @owner: huangwei
-- 测试向 FOR ALL TABLES 的 publication 设置表
-- 预期结果：失败
ALTER PUBLICATION testpub_foralltables SET TABLE pub_test.testpub_nopk;
-- ERROR:  publication "testpub_foralltables" is defined as FOR ALL TABLES
-- DETAIL:  Tables cannot be added to or dropped from FOR ALL TABLES publications.