-- @testpoint: Regress, Function, UTILS_Regproc
-- @owner: wuxiaofeng 
-- 用例描述 27：验证不存在的对象（`to_regclass` 和 `to_regtype`）
-- 预期结果：返回 NULL，不报错
SELECT to_regclass('pg_classes');
SELECT to_regtype('int3');