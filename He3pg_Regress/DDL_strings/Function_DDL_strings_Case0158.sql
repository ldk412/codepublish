-- @testpoint: Regress, Function, DDL_strings
-- @owner:jiamin
-- 测试其他字符串函数，成功
SET bytea_output TO escape;
SELECT encode(overlay(E'Th\\000omas'::bytea PLACING E'Th\\001omas'::bytea FROM 2),'escape');

