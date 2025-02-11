-- @testpoint: Regress, Function, DDL_text
-- @owner:jiamin
-- 测试隐式类型转换在字符串连接中的特例，成功
SELECT 'four: '::text || 2+2;
-- 预期结果：
-- ?column?
-- ----------
--  four: 4
-- (1 row)