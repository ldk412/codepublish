-- @testpoint: Regress, Function, Procedure_Publication
-- @owner: huangwei
-- 创建 publication 并设置发布类型
-- 预期结果：成功
CREATE PUBLICATION testpib_ins_trunct WITH (publish = insert);
ALTER PUBLICATION testpub_default SET (publish = update);