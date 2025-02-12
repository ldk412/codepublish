-- @testpoint: Regress, Function, DDL_strings
-- @owner:jiamin

-- 测试 regexp_matches 函数（大小写不敏感），成功
SELECT regexp_matches('foObARbEqUEbAz', $re$(bar)(beque)$re$, 'i');
-- 预期结果：
-- {bAR,bEqUE}

