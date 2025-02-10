-- @testpoint: Regress, Function, Procedure_Publication
-- @owner: huangwei
-- 测试向 publication 添加视图
-- 预期结果：失败
ALTER PUBLICATION testpub_default ADD TABLE testpub_view;
