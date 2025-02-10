-- @testpoint: Regress, Function, Procedure_Publication
-- @owner: huangwei
-- 测试错误的 publication 参数
-- 预期结果：失败
CREATE PUBLICATION testpub_xxx WITH (foo);
-- ERROR:  unrecognized publication parameter: foo