-- @testpoint: Regress, Function, Select_Parallel
-- @owner: ruanxiaodong


-- 测试与返回集合的函数（Set-Returning Functions，SRFs）的交互
-- 预期成功

SELECT * FROM information_schema.foreign_data_wrapper_options
ORDER BY 1, 2, 3;