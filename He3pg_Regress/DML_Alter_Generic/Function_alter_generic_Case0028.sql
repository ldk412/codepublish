-- @testpoint: Regress, Function, alter_generic
-- @owner: ruanxiaodong
-- 创建操作类，成功

DROP OPERATOR CLASS alt_opc1 USING hash;
DROP OPERATOR CLASS alt_opc2 USING hash;
CREATE OPERATOR CLASS alt_opc1 FOR TYPE uuid USING hash AS STORAGE uuid;
CREATE OPERATOR CLASS alt_opc2 FOR TYPE uuid USING hash AS STORAGE uuid;