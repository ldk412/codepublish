-- @testpoint: Regress, Function, Procedure_Publication
-- @owner: huangwei
-- 测试向 FOR ALL TABLES 的 publication 添加表
-- 预期结果：失败
ALTER PUBLICATION testpub_foralltables ADD TABLE testpub_tbl2;
-- ERROR:  publication "testpub_foralltables" is defined as FOR ALL TABLES
-- DETAIL:  Tables cannot be added to or dropped from FOR ALL TABLES publications.