-- @testpoint: Regress, Function, alter_generic
-- @owner: ruanxiaodong
-- 重命名操作类，成功
ALTER OPERATOR CLASS alt_opc1 USING hash RENAME TO alt_opc3;  -- OK