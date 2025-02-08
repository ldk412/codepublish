-- @testpoint: Regress, Function, Transaction_Portals
-- @owner: wuxiaofeng 
-- 创建临时表并插入数据，成功
CREATE TEMP TABLE uctest(f1 int, f2 text);
INSERT INTO uctest VALUES (1, 'one'), (2, 'two'), (3, 'three');

-- 声明游标并获取数据，成功
BEGIN;
DECLARE c1 CURSOR FOR SELECT * FROM uctest FOR UPDATE;

-- 获取数据，成功
FETCH c1;

-- 更新当前行，成功
UPDATE uctest SET f1 = 8 WHERE CURRENT OF c1;

-- 检查更新结果，成功
SELECT * FROM uctest;

-- 关闭游标，成功
CLOSE c1;

-- 提交事务，成功
COMMIT;