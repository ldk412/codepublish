-- @testpoint: Regress, Function, DDL_strings
-- @owner:jiamin
-- 测试 regexp_replace 函数，成功

SELECT regexp_replace('AAA   BBB   CCC   ', E'\\s+', ' ', 'g');
-- 预期结果：
-- AAA BBB CCC 
