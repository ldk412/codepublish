-- @testpoint: Regress, Function, DDL_object_address
-- @owner:jiamin
-- 前置：检查资源是否存在，如存在则清理资源，预期成功
DROP PUBLICATION if exists addr_pub;
DROP TABLE if exists addr_nsp.gentable;
DROP SCHEMA if exists addr_nsp CASCADE;
-- 创建模式，成功
CREATE SCHEMA addr_nsp;
-- 创建普通表，成功
CREATE TABLE addr_nsp.gentable (
                                   a serial primary key CONSTRAINT a_chk CHECK (a > 0),
                                   b text DEFAULT 'hello');


-- 测试用例：创建发布，成功
CREATE PUBLICATION addr_pub FOR TABLE addr_nsp.gentable;

--清理资源，成功
DROP PUBLICATION addr_pub;
DROP TABLE addr_nsp.gentable;
DROP SCHEMA  addr_nsp CASCADE;



