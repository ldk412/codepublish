-- @testpoint: Regress, Function, UTILS_Regproc
-- @owner: wuxiaofeng 
-- 用例描述 28：验证不存在的对象（带模式名的 `to_regoper` 和 `to_regoperator`）
-- 预期结果：返回 NULL，不报错
SELECT to_regoper('ng_catalog.||/');
SELECT to_regoperator('ng_catalog.+(int4,int4)');