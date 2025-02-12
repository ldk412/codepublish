-- @testpoint: Regress, Function, Json_encoding
-- @owner: zhangtao

-- 测试 JSON 处理正确的 Unicode 代理对，预期成功
SELECT json '{ "a":  "\ud83d\ude04\ud83d\udc36" }' -> 'a' as correct_in_utf8;

