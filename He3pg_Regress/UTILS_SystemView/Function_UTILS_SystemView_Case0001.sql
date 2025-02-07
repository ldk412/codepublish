-- @testpoint: Regress, Function, UTILS_SystemView
-- @owner: wuxiaofeng 
-- 用例描述1：检查 pg_available_extension_versions 的数量
-- 预期结果：成功（查询结果应为 true）
SELECT count(*) >= 0 AS ok FROM pg_available_extension_versions;