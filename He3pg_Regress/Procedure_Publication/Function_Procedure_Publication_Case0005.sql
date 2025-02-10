-- @testpoint: Regress, Function, Procedure_Publication
-- @owner: huangwei
-- 测试错误的 publish 值
-- 预期结果：失败
CREATE PUBLICATION testpub_xxx WITH (publish = 'cluster, vacuum');
-- ERROR:  unrecognized "publish" value: "cluster"