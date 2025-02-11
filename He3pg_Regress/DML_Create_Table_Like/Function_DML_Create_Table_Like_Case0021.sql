-- @testpoint: Regress, Function, DML_Create_Table_Like
-- @owner: huangwei
-- 测试 LIKE 其他关系类型，预期成功
CREATE TABLE ctlt4 (a int, b text);
CREATE SEQUENCE ctlseq1;
-- 预期失败：relation "ctlseq1" is invalid in LIKE clause
CREATE TABLE ctlt10 (LIKE ctlseq1);
CREATE VIEW ctlv1 AS SELECT * FROM ctlt4;
CREATE TABLE ctlt11 (LIKE ctlv1);
CREATE TABLE ctlt11a (LIKE ctlv1 INCLUDING ALL);
CREATE TYPE ctlty1 AS (a int, b text);
CREATE TABLE ctlt12 (LIKE ctlty1);
DROP SEQUENCE ctlseq1;
DROP TYPE ctlty1;
DROP VIEW ctlv1;
DROP TABLE IF EXISTS ctlt4, ctlt10, ctlt11, ctlt11a, ctlt12;