-- @testpoint: Regress, Function, alter_generic
-- @owner: ruanxiaodong
-- 重命名操作类，预期失败
ALTER OPERATOR CLASS alt_opc1 USING hash RENAME TO alt_opc4;  -- fail