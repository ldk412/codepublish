-- @testpoint: Regress, Function, Transaction_Portals
-- @owner: wuxiaofeng 
-- 创建临时表和继承表，成功
CREATE TEMP TABLE uctest(f1 int, f2 text);
CREATE TEMP TABLE ucchild() INHERITS (uctest);
INSERT INTO uctest VALUES (1, 'one'), (2, 'two'), (3, 'three');
INSERT INTO ucchild VALUES (100, 'hundred');

-- 声明游标并获取数据，成功
BEGIN;
DECLARE c1 CURSOR FOR SELECT * FROM uctest FOR UPDATE;

-- 获取数据，成功
FETCH 1 FROM c1;

-- 更新当前行，成功
UPDATE uctest SET f1 = f1 + 10 WHERE CURRENT OF c1;

-- 获取更多数据，成功
FETCH 1 FROM c1;

-- 再次更新当前行，成功
UPDATE uctest SET f1 = f1 + 10 WHERE CURRENT OF c1;

-- 获取更多数据，成功
FETCH 1 FROM c1;

-- 再次更新当前行，成功
UPDATE uctest SET f1 = f1 + 10 WHERE CURRENT OF c1;

-- 获取更多数据，成功
FETCH 1 FROM c1;

-- 提交事务，成功
COMMIT;

-- 检查更新结果，成功
SELECT * FROM uctest;