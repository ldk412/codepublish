-- @testpoint: Regress, Function, DDL_strings
-- @owner:jiamin
-- 测试其他字符串函数，成功
SET bytea_output TO escape;
SELECT encode(overlay(E'Th\\000omas'::bytea PLACING E'\\002\\003'::bytea FROM 5 FOR 3),'escape');
-- 预期结果：
-- Th\000o