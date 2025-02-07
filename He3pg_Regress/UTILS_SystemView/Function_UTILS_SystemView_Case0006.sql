-- @testpoint: Regress, Function, UTILS_SystemView
-- @owner: wuxiaofeng 
-- 用例描述6：检查 pg_hba_file_rules 的数量
-- 预期结果：成功（查询结果应为 true）
SELECT count(*) > 0 AS ok FROM pg_hba_file_rules;