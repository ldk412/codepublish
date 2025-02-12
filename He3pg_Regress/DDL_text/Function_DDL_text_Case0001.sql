-- @testpoint: Regress, Function, DDL_text
-- @owner:jiamin
-- 比较两个相同的文本字符串，成功
SELECT text 'this is a text string' = text 'this is a text string' AS true;
-- 预期结果：
-- true
-- ------
--  true
-- (1 row)