-- @testpoint: Regress, Function, Filecache_WriteParallel
-- @owner: wuxiaofeng 
-- 用例描述 7：创建物化视图并验证数据
-- 预期结果：成功
CREATE MATERIALIZED VIEW parallel_mat_view AS
    SELECT length(stringu1) FROM tenk1 GROUP BY length(stringu1);
DROP MATERIALIZED VIEW parallel_mat_view;