-- @testpoint: Regress, Function, DDL_strings
-- @owner:jiamin
-- 测试无效的正则表达式选项，失败
SELECT regexp_split_to_table('thE QUick bROWn FOx jUMPs ovEr The lazy dOG', 'e', 'zippy');
-- ERROR: invalid regular expression option: "z"