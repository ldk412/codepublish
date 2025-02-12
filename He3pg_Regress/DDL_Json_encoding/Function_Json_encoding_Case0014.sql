-- @testpoint: Regress, Function, Json_encoding
-- @owner: zhangtao 

-- 测试 JSONB 处理简单 Unicode 转义，预期失败，合理报错
SELECT jsonb '{ "a":  "null \u0000 escape" }' as fails; -- ERROR, U+0000 is not allowed