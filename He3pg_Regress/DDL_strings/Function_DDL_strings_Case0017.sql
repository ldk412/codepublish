-- @testpoint: Regress, Function, DDL_strings
-- @owner:jiamin
-- 测试 regexp_matches 函数（全局匹配），成功
SELECT regexp_matches('foobarbequebazilbarfbonk', $re$(b[^b]+)(b[^b]+)$re$, 'g');
-- 预期结果：
-- {bar,beque}
-- {bazil,barf}