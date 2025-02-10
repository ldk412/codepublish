-- @testpoint: Regress, Function, Procedure_Publication
-- @owner: huangwei
-- 测试从 FOR ALL TABLES 的 publication 删除表
-- 预期结果：失败
ALTER PUBLICATION testpub_foralltables DROP TABLE testpub_tbl2;
-- ERROR:  publication "testpub_foralltables" is defined as FOR ALL TABLES
-- DETAIL:  Tables cannot be added to or dropped from FOR ALL TABLES publications.