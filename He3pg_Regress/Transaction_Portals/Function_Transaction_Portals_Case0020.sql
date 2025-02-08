-- @testpoint: Regress, Function, Transaction_Portals
-- @owner: wuxiaofeng 
-- 创建临时表并插入数据，成功
CREATE TEMP TABLE uctest(f1 int, f2 text);
INSERT INTO uctest VALUES (1, 'one'), (2, 'two'), (3, 'three');

-- 声明游标并获取数据，成功
BEGIN;
DECLARE c1 CURSOR FOR SELECT * FROM uctest;

-- 获取数据，成功
FETCH 2 FROM c1;

-- 删除当前行，成功
DELETE FROM uctest WHERE CURRENT OF c1;

-- 检查删除结果，成功
SELECT * FROM uctest;

-- 关闭游标，成功
CLOSE c1;

-- 提交事务，成功
COMMIT;