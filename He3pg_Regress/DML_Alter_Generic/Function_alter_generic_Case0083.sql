-- @testpoint: Regress, Function, alter_generic
-- @owner: ruanxiaodong
-- 创建函数，成功
DROP FUNCTION IF EXISTS fn_opf15;
CREATE FUNCTION fn_opf15 (int4, int2) RETURNS BIGINT AS 'SELECT NULL::BIGINT;' LANGUAGE SQL;