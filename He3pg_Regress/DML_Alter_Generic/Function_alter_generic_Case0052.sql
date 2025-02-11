-- @testpoint: Regress, Function, alter_generic
-- @owner: ruanxiaodong
-- 更改操作族的模式，预期失败（名称冲突）
ALTER OPERATOR FAMILY alt_opf2 USING hash SET SCHEMA alt_nsp2;  -- failed (name conflict)