-- @testpoint: Regress, Function, Procedure_Publication
-- @owner: huangwei
-- 创建 publication 并添加注释
-- 预期结果：成功
CREATE PUBLICATION testpub_default;
COMMENT ON PUBLICATION testpub_default IS 'test publication';
SELECT obj_description(p.oid, 'pg_publication') FROM pg_publication p WHERE pubname = 'testpub_default';
-- obj_description  
-- ------------------
-- test publication
-- (1 row)