-- @testpoint: Regress, Function, Misc_Functions
-- @owner: lijing3
-- 测试 num_nonnulls() 和 num_nulls() 函数的边界情况
-- 测试无参数（预期失败）
SELECT num_nonnulls(); -- 预期失败：至少需要一个参数
SELECT num_nulls(); -- 预期失败：至少需要一个参数