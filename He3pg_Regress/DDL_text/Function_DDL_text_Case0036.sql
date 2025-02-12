-- @testpoint: Regress, Function, DDL_text
-- @owner:jiamin
-- 测试 format 函数，成功
SELECT format('INSERT INTO %I VALUES(%L,%L)', 'mytab', 10, 'Hello');
-- 预期结果：
-- format
-- ----------------------------------------
-- INSERT INTO mytab VALUES('10','Hello')
-- (1 row)