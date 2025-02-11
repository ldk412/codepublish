-- @testpoint: Regress, Function, alter_generic
-- @owner: ruanxiaodong
-- 更改操作类的所有者，成功
ALTER OPERATOR CLASS alt_opc1 USING hash OWNER TO regress_alter_generic_user2;
ALTER OPERATOR CLASS alt_opc2 USING hash OWNER TO regress_alter_generic_user2;