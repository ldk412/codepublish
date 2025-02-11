-- @testpoint: Regress, Function, Json_encoding
-- @owner: zhangtao 

-- 测试 JSON 处理错误的 Unicode 代理对，预期失败，合理报错
SELECT json '{ "a":  "\ud83d\ud83d" }' -> 'a'; -- ERROR, 2 high surrogates in a row
SELECT json '{ "a":  "\ude04\ud83d" }' -> 'a'; -- ERROR, surrogates in wrong order
SELECT json '{ "a":  "\ud83dX" }' -> 'a'; -- ERROR, orphan high surrogate
SELECT json '{ "a":  "\ude04X" }' -> 'a'; -- ERROR, orphan low surrogate
