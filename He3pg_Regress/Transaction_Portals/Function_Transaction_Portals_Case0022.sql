-- @testpoint: Regress, Function, Transaction_Portals
-- @owner: wuxiaofeng 
-- 创建临时表并插入数据，成功
CREATE TEMP TABLE uctest(f1 int, f2 text);
INSERT INTO uctest VALUES (1, 'one'), (2, 'two'), (3, 'three');

-- 声明游标并获取数据，成功
BEGIN;
DECLARE c1 CURSOR FOR SELECT * FROM uctest;

-- 获取数据，成功
FETCH c1;

-- 更新当前行，成功
UPDATE uctest SET f1 = f1 + 10 WHERE CURRENT OF c1;

-- 再次更新当前行，成功
UPDATE uctest SET f1 = f1 + 10 WHERE CURRENT OF c1;

-- 删除当前行，成功
DELETE FROM uctest WHERE CURRENT OF c1;

-- 尝试再次删除当前行，预期失败
-- DELETE FROM uctest WHERE CURRENT OF c1; -- no-op

-- 尝试再次更新当前行，预期失败
-- UPDATE uctest SET f1 = f1 + 10 WHERE CURRENT OF c1; -- no-op

-- 关闭游标，成功
CLOSE c1;

-- 回滚事务，成功
ROLLBACK;