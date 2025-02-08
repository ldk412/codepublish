-- @testpoint: Regress, Function, UTILS_Regproc
-- @owner: wuxiaofeng 
-- 用例描述 10：验证带模式名的 `to_regoper` 和 `to_regoperator`
-- 预期结果：成功
SELECT to_regoper('pg_catalog.||/');
SELECT to_regoperator('pg_catalog.+(int4,int4)');