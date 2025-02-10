-- @testpoint: Regress, Function, DML_conversion
-- @owner: xuhaixia 
-- 创建默认转换，成功
CREATE DEFAULT CONVERSION public.mydef FOR 'LATIN1' TO 'UTF8' FROM iso8859_1_to_utf8;