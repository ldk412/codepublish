-- @testpoint: Regress, Function, DQL_Select
-- @owner: zhangrongzhen 
-- 测试用例30：测试部分索引的查询，成功
EXPLAIN (COSTS OFF)
SELECT unique2 FROM onek2 WHERE unique2 = 11 AND stringu1 < 'C';
-- 预期结果：不使用部分索引 onek2_u2_prtl

