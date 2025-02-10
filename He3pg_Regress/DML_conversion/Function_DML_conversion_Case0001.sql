-- @testpoint: Regress, Function, DML_conversion
-- @owner: xuhaixia 
-- 创建用户定义的转换，成功
CREATE USER regress_conversion_user WITH NOCREATEDB NOCREATEROLE;
SET SESSION AUTHORIZATION regress_conversion_user;
CREATE CONVERSION myconv FOR 'LATIN1' TO 'UTF8' FROM iso8859_1_to_utf8;