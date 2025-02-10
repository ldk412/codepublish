-- @testpoint: Regress, Function, DML_conversion
-- @owner: xuhaixia 
-- 为不存在的转换添加注释，失败
-- 预期失败：转换 "myconv_bad" 不存在
COMMENT ON CONVERSION myconv_bad IS 'foo';