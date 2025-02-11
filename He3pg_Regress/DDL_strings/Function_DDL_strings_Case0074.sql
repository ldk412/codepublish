-- @testpoint: Regress, Function, DDL_strings
-- @owner:jiamin
-- 测试 regexp_replace 函数，成功
SELECT regexp_replace('1112223333', E'(\\d{3})(\\d{3})(\\d{4})', E'(\\1) \\2-\\3');
-- 预期结果：
-- (111) 222-3333
