-- @testpoint: Regress, Function, DDL_Inherit
-- @owner: lijing3
--17：验证继承表的重命名操作
DROP TABLE if exists inhts;
DROP TABLE if exists inht1 cascade;
DROP TABLE if exists inhs1;
CREATE TABLE inht1 (a int, b int);
CREATE TABLE inhs1 (b int, c int);
CREATE TABLE inhts (d int) INHERITS (inht1, inhs1);

ALTER TABLE inht1 RENAME a TO aa;
--ALTER TABLE inht1 RENAME b TO bb;                -- to be failed
--ALTER TABLE inhts RENAME aa TO aaa;      -- to be failed
ALTER TABLE inhts RENAME d TO dd;
\d+ inhts

DROP TABLE inhts;
