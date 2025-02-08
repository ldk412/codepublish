-- @testpoint: Regress, Function, UTILS_GUC
-- @owner: wuxiaofeng 
-- 用例描述 18：测试无效的 SET 参数值
-- 预期：失败（参数值无效）
SET seq_page_cost TO 'NaN';
SET vacuum_cost_delay TO '10s';