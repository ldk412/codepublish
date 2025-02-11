-- @testpoint: Regress, Function, Json_encoding
-- @owner: zhangtao

-- 测试 JSONB 基本 Unicode 输入，预期成功
SELECT '"\u0045"'::jsonb;
SELECT octet_length('"\uaBcD"'::jsonb::text);





