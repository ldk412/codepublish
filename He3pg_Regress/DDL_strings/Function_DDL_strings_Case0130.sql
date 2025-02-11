-- @testpoint: Regress, Function, DDL_strings
-- @owner:jiamin
-- 测试 escape_string_warning 和 standard_conforming_strings 参数，成功
SET escape_string_warning = off;
SET standard_conforming_strings = off;
SHOW standard_conforming_strings;
-- 预期结果：
-- off

