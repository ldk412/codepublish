-- @testpoint: Regress, Function, alter_generic
-- @owner: ruanxiaodong

-- 创建函数，成功
DROP FUNCTION IF EXISTS fn_opf13;
CREATE FUNCTION fn_opf13 (int4) RETURNS BIGINT AS 'SELECT NULL::BIGINT;' LANGUAGE SQL;