-- @testpoint: Regress, Function, Transaction_Hs_Standby_Allowed
-- @owner: zhongshikang 
-- 使用游标
BEGIN;
DECLARE hsc CURSOR FOR SELECT * FROM hs3;
FETCH NEXT FROM hsc;
FETCH FIRST FROM hsc;
FETCH LAST FROM hsc;
FETCH 1 FROM hsc;
CLOSE hsc;
COMMIT;
-- 预期：成功使用游标并获取数据
-- 结果：
--  col1
-- ------
--  113
-- (1 row)
--  col1
-- ------
--  113
-- (1 row)
--  col1
-- ------
--  115
-- (1 row)
--  col1
-- ------
-- (0 rows)