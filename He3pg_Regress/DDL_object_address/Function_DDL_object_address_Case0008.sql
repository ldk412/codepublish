-- @testpoint: Regress, Function, DDL_object_address
-- @owner:jiamin
-- 前置：检查资源是否存在，如存在则清理资源，预期成功
DROP  VIEW if exists  addr_nsp.genview;
DROP TABLE if exists addr_nsp.gentable;
DROP SCHEMA if exists addr_nsp CASCADE;
-- 创建模式，成功
CREATE SCHEMA addr_nsp;
--创建普通表，成功
CREATE TABLE addr_nsp.gentable (
                                   a serial primary key CONSTRAINT a_chk CHECK (a > 0),
                                   b text DEFAULT 'hello');


--测试用例：创建视图，成功
CREATE VIEW addr_nsp.genview AS SELECT * from addr_nsp.gentable;

--清理资源，成功
DROP VIEW addr_nsp.genview;
DROP TABLE  addr_nsp.gentable;
DROP SCHEMA addr_nsp CASCADE;