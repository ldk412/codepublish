-- @testpoint: ����rownum������ͼ���ɹ�
-- @owner: fanfada

set compatible_mode to oracle;
show compatible_mode;
DROP TABLE IF EXISTS tb_test cascade;
drop view if exists v_test;
drop view if exists v_test1;

CREATE TABLE tb_test(c1 int,c2 text,c3 text);
INSERT INTO tb_test VALUES(1,'a','b');

CREATE OR REPLACE VIEW v_test AS SELECT ROWNUM FROM tb_test;
--\d+ v_test;
CREATE OR REPLACE VIEW v_test1 AS SELECT ROWNUM FROM tb_test;
--\d+ v_test1;

DROP VIEW v_test;
DROP VIEW v_test1;
DROP TABLE tb_test;
set compatible_mode to pg;
