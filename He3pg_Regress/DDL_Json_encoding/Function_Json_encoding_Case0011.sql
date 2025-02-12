-- @testpoint: Regress, Function, Json_encoding
-- @owner: zhangtao

-- 测试 JSON 提取值，预期失败，合理报错
SELECT json '{ "a":  "null \u0000 escape" }' ->> 'a' as fails; -- ERROR, U+0000 is not allowed