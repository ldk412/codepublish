-- @testpoint: Regress, Function, Procedure_Publication
-- @owner: huangwei
-- 验证 publication 的属性
-- 预期结果：成功
SELECT pubname, puballtables FROM pg_publication WHERE pubname = 'testpub_foralltables';
--       pubname        | puballtables 
-- ----------------------+--------------
--  testpub_foralltables | t
-- (1 row)