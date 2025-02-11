-- @testpoint: Regress, Function, alter_generic
-- @owner: ruanxiaodong
-- 创建新的操作族和操作类，成功

DROP OPERATOR FAMILY alt_opf1 USING hash;
DROP OPERATOR FAMILY alt_opf2 USING hash;
DROP OPERATOR CLASS alt_opc1 USING hash;
DROP OPERATOR CLASS alt_opc2 USING hash;

CREATE OPERATOR FAMILY alt_opf1 USING hash;
CREATE OPERATOR FAMILY alt_opf2 USING hash;
CREATE OPERATOR CLASS alt_opc1 FOR TYPE macaddr USING hash AS STORAGE macaddr;
CREATE OPERATOR CLASS alt_opc2 FOR TYPE macaddr USING hash AS STORAGE macaddr;