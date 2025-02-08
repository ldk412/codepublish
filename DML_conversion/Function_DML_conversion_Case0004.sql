-- @testpoint: Regress, Function, DML_conversion
-- @owner: xuhaixia 
-- 创建具有相同模式/源编码/目标编码的默认转换，失败
-- 预期失败：默认转换对于 LATIN1 到 UTF8 已经存在
CREATE DEFAULT CONVERSION public.mydef2 FOR 'LATIN1' TO 'UTF8' FROM iso8859_1_to_utf8;