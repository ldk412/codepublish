-- @testpoint: Regress, Function, UTILS_Regproc
-- @owner: wuxiaofeng 
-- 用例描述 25：验证不存在的对象（`to_regoper` 和 `to_regoperator`）
-- 预期结果：返回 NULL，不报错
SELECT to_regoper('||//');
SELECT to_regoperator('++(int4,int4)');