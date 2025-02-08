-- @testpoint: Regress, Function, Transaction_Portals
-- @owner: wuxiaofeng 
-- 创建表并插入数据，成功
BEGIN;
CREATE TABLE current_check (currentid int, payload text);
CREATE TABLE current_check_1 () INHERITS (current_check);
CREATE TABLE current_check_2 () INHERITS (current_check);
INSERT INTO current_check_1 SELECT i, 'p' || i FROM generate_series(1,9) i;
INSERT INTO current_check_2 SELECT i, 'P' || i FROM generate_series(10,19) i;

-- 声明游标并获取数据，成功
DECLARE c1 SCROLL CURSOR FOR SELECT * FROM current_check;

-- 获取数据，成功
FETCH ABSOLUTE 12 FROM c1;

-- 获取更多数据，成功
FETCH ABSOLUTE 8 FROM c1;

-- 删除当前行，成功
DELETE FROM current_check WHERE CURRENT OF c1 RETURNING *;

-- 获取更多数据，成功
FETCH ABSOLUTE 13 FROM c1;

-- 获取更多数据，成功
FETCH ABSOLUTE 1 FROM c1;

-- 删除当前行，成功
DELETE FROM current_check WHERE CURRENT OF c1 RETURNING *;

-- 检查剩余数据，成功
SELECT * FROM current_check;

-- 关闭游标，成功
CLOSE c1;

-- 提交事务，成功
COMMIT;