-- @testpoint: Regress, Function, Transaction_Portals
-- @owner: wuxiaofeng 
-- 创建表并插入数据，成功
BEGIN;
SET TRANSACTION ISOLATION LEVEL SERIALIZABLE;
CREATE TABLE cursor (a int);
INSERT INTO cursor VALUES (1);

-- 声明游标并更新数据，成功
DECLARE c1 NO SCROLL CURSOR FOR SELECT * FROM cursor FOR UPDATE;
UPDATE cursor SET a = 2;

-- 获取数据，成功
FETCH ALL FROM c1;

-- 提交事务，成功
COMMIT;

-- 删除表，成功
DROP TABLE cursor;