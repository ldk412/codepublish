-- @testpoint: Regress, Function, Json_encoding
-- @owner: zhangtao 

-- 测试 JSON 基本 Unicode 输入，预期失败，合理报错
SELECT '"\u"'::json; -- ERROR, incomplete escape
SELECT '"\u00"'::json; -- ERROR, incomplete escape
SELECT '"\u000g"'::json; -- ERROR, g is not a hex digit

