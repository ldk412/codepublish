-- @testpoint: Regress, Function, Json_encoding
-- @owner: zhangtao 

-- 测试 JSONB 处理简单 Unicode 转义，预期成功
SELECT jsonb '{ "a":  "the Copyright \u00a9 sign" }' as correct_in_utf8;
SELECT jsonb '{ "a":  "dollar \u0024 character" }' as correct_everywhere;
SELECT jsonb '{ "a":  "dollar \\u0024 character" }' as not_an_escape;

