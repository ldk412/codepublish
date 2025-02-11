-- @testpoint: Regress, Function, Json_encoding
-- @owner: zhangtao 

-- 测试 JSONB 基本 Unicode 输入，预期失败，合理报错
SELECT '"\u"'::jsonb; -- ERROR, incomplete escape
SELECT '"\u00"'::jsonb; -- ERROR, incomplete escape
SELECT '"\u000g"'::jsonb; -- ERROR, g is not a hex digit
SELECT '"\u0000"'::jsonb; -- ERROR, we don't support U+0000