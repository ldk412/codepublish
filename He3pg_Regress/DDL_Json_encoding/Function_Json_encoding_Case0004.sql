-- @testpoint: Regress, Function, Json_encoding
-- @owner: zhangtao 
-- 测试 JSON 提取值，预期成功
SELECT json '{ "a":  "the Copyright \u00a9 sign" }' ->> 'a' as correct_in_utf8;
SELECT json '{ "a":  "dollar \u0024 character" }' ->> 'a' as correct_everywhere;
SELECT json '{ "a":  "dollar \\u0024 character" }' ->> 'a' as not_an_escape;


