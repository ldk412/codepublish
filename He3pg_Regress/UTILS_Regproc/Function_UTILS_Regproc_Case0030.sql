-- @testpoint: Regress, Function, UTILS_Regproc
-- @owner: wuxiaofeng 
-- 用例描述 30：验证不存在的对象（带模式名的 `to_regclass` 和 `to_regtype`）
-- 预期结果：返回 NULL，不报错
SELECT to_regclass('ng_catalog.pg_class');
SELECT to_regtype('ng_catalog.int4');