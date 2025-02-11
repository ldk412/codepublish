-- @testpoint: Regress, Function, DDL_text
-- @owner:jiamin
-- 测试 format 函数，成功
SELECT format('INSERT INTO %I VALUES(%L,%L)', 'mytab', NULL, 'Hello');
-- -- 预期结果：
-- format
-- ----------------------------------------
-- INSERT INTO mytab VALUES(NULL,'Hello')
-- (1 row)