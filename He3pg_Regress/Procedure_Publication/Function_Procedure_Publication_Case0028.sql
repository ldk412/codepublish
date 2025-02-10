-- @testpoint: Regress, Function, Procedure_Publication
-- @owner: huangwei
-- 测试向 publication 添加分区表
-- 预期结果：成功
ALTER PUBLICATION testpub_default ADD TABLE testpub_tbl1;
ALTER PUBLICATION testpub_default ADD TABLE pub_test.testpub_nopk;
ALTER PUBLICATION testpib_ins_trunct ADD TABLE pub_test.testpub_nopk, testpub_tbl1;