-- @testpoint: Regress, Function, DDL_text
-- @owner:jiamin
-- 比较两个不同的文本字符串，成功
SELECT text 'this is a text string' = text 'this is a text strin' AS false;
-- 预期结果：
-- false
-- -------
--  false
-- (1 row)
