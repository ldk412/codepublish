-- @testpoint: Regress, Function, Json_encoding
-- @owner: zhangtao 

-- 测试 JSONB 提取值，预期失败，合理报错
SELECT jsonb '{ "a":  "null \u0000 escape" }' ->> 'a' as fails; -- ERROR, U+0000 is not allowed