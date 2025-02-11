-- @testpoint: Regress, Function, alter_generic
-- @owner: ruanxiaodong
-- 创建转换，成功
CREATE CONVERSION alt_conv1 FOR 'LATIN1' TO 'UTF8' FROM iso8859_1_to_utf8;
CREATE CONVERSION alt_conv2 FOR 'LATIN1' TO 'UTF8' FROM iso8859_1_to_utf8;