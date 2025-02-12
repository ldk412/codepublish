-- @testpoint: Regress, Function, alter_generic
-- @owner: ruanxiaodong
-- 更改操作类的模式，预期失败（名称冲突）
ALTER OPERATOR CLASS alt_opc2 USING hash SET SCHEMA alt_nsp2;  -- failed (name conflict)