-- @testpoint: Regress, Function, DDL_strings
-- @owner:jiamin
-- 测试 regexp_split_to_table 函数，成功
SELECT regexp_split_to_array('the quick brown fox jumps over the lazy dog', $re$\s+$re$);
-- 预期结果：
-- {the,quick,brown,fox,jumps,over,the,lazy,dog}