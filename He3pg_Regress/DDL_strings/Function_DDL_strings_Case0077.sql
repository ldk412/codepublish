-- @testpoint: Regress, Function, DDL_strings
-- @owner:jiamin
-- 测试 regexp_matches 函数，成功
SELECT regexp_matches('foobarbequebaz', $re$(bar)(beque)$re$);
-- 预期结果：
-- {bar,beque}
