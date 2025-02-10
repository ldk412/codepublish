-- @testpoint: Regress, Function, DDL_Interval
-- @owner: zhangwenlin 
-- 测试用例：检查'30天'是否等于'1个月'（根据哈希函数）
-- 预期：失败（因为30天不等于1个月）
select '30 days'::interval = '1 month'::interval as t;
-- 预期：失败（因为30天不等于1个月）
select interval_hash('30 days'::interval) = interval_hash('1 month'::interval) as t;
