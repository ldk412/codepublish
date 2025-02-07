-- @testpoint: Regress, Function, UTILS_SystemView
-- @owner: wuxiaofeng 
-- 用例描述3：检查 pg_config 的数量
-- 预期结果：成功（查询结果应为 true）
SELECT count(*) > 20 AS ok FROM pg_config;