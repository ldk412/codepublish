-- @testpoint: Regress, Function, DML_conversion
-- @owner: xuhaixia 
-- 创建同名的用户定义转换，失败
-- 预期失败：转换 "myconv" 已经存在
CREATE CONVERSION myconv FOR 'LATIN1' TO 'UTF8' FROM iso8859_1_to_utf8;