-- @testpoint: Regress, Function, DML_conversion
-- @owner: xuhaixia 
-- 将用户定义的转换注释设置为 NULL，成功
COMMENT ON CONVERSION myconv IS NULL;