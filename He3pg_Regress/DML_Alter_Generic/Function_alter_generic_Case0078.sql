-- @testpoint: Regress, Function, alter_generic
-- @owner: ruanxiaodong
-- 创建函数，成功
DROP FUNCTION IF EXISTS fn_opf14;
CREATE FUNCTION fn_opf14 (int4) RETURNS BIGINT AS 'SELECT NULL::BIGINT;' LANGUAGE SQL;