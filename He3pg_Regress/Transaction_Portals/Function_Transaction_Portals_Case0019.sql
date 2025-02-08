-- @testpoint: Regress, Function, Transaction_Portals
-- @owner: wuxiaofeng 
-- 创建游标，成功
BEGIN;
DECLARE foo1 CURSOR WITH HOLD FOR SELECT 1;
DECLARE foo2 CURSOR WITHOUT HOLD FOR SELECT 1;

-- 关闭所有游标，成功
CLOSE ALL;

-- 检查游标是否关闭，成功
SELECT name FROM pg_cursors ORDER BY 1;

-- 提交事务，成功
COMMIT;