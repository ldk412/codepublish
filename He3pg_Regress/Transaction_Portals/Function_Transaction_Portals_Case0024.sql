-- @testpoint: Regress, Function, Transaction_Portals
-- @owner: wuxiaofeng 
-- 创建临时表并插入数据，成功
CREATE TEMP TABLE uctest(f1 int, f2 text);
INSERT INTO uctest VALUES (1, 'one'), (2, 'two'), (3, 'three');

-- 声明游标并获取数据，成功
BEGIN;
DECLARE c1 CURSOR FOR SELECT * FROM uctest a, uctest b WHERE a.f1 = b.f1 + 5 FOR SHARE OF a;

-- 获取数据，成功
FETCH 1 FROM c1;

-- 更新当前行，成功
UPDATE uctest SET f1 = f1 + 10 WHERE CURRENT OF c1;

-- 检查更新结果，成功
SELECT * FROM uctest;

-- 关闭游标，成功
CLOSE c1;

-- 回滚事务，成功
ROLLBACK;