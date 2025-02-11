-- @testpoint: Regress, Function, alter_generic
-- @owner: ruanxiaodong
-- 更改操作类的模式，预期失败（不是所有者）
ALTER OPERATOR CLASS alt_opc3 USING hash SET SCHEMA alt_nsp2;  -- failed (not owner)