-- @testpoint: Regress, Function, Aggregates
-- @owner: zhangwenlin 
-- 测试 dense_rank 函数，成功
SELECT dense_rank(x) WITHIN GROUP (ORDER BY x) FROM (VALUES (1),(1),(2),(2),(3),(3)) v(x) GROUP BY (x) ORDER BY 1;