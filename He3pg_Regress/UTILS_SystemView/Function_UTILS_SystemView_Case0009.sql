-- @testpoint: Regress, Function, UTILS_SystemView
-- @owner: wuxiaofeng 
-- 用例描述9：检查 pg_prepared_xacts 的数量
-- 预期结果：成功（查询结果应为 true）
SELECT count(*) >= 0 AS ok FROM pg_prepared_xacts;