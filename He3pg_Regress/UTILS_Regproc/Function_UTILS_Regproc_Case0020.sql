-- @testpoint: Regress, Function, UTILS_Regproc
-- @owner: wuxiaofeng 
-- 用例描述 20：验证不存在的对象（带模式名的 `regoper` 和 `regoperator`）
-- 预期失败：对象不存在
SELECT regoper('ng_catalog.||/');
SELECT regoperator('ng_catalog.+(int4,int4)');