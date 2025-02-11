-- @testpoint: Regress, Function, DDL_strings
-- @owner:jiamin
-- 测试无效的正则表达式选项，失败
SELECT regexp_replace('AAA aaa', 'A+', 'Z', 'z');
-- ERROR: invalid regular expression option: "z"