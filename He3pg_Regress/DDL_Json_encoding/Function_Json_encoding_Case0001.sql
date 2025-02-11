-- @testpoint: Regress, Function, Json_encoding
-- @owner: zhangtao 

-- 测试 JSON 基本 Unicode 输入，预期成功
SELECT '"\u0000"'::json;
SELECT '"\uaBcD"'::json;


