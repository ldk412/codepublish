-- @testpoint: Regress, Function, Transaction_Portals
-- @owner: wuxiaofeng 
-- 创建临时表并插入数据，成功
CREATE TEMP TABLE uctest(f1 int, f2 text);
INSERT INTO uctest VALUES (1, 'one'), (2, 'two'), (3, 'three');

-- 声明游标并尝试删除，预期失败
-- DELETE FROM uctest WHERE CURRENT OF c1; -- fail, no such cursor
-- ERROR:  cursor "c1" does not exist

-- 声明带持有选项的游标并尝试删除，预期失败
BEGIN;
DECLARE cx CURSOR WITH HOLD FOR SELECT * FROM uctest;
-- DELETE FROM uctest WHERE CURRENT OF cx; -- fail, can't use held cursor
-- ERROR:  cursor "cx" is held from a previous transaction
ROLLBACK;

-- 声明游标并尝试删除，预期失败
BEGIN;
DECLARE c CURSOR FOR SELECT * FROM tenk2;
-- DELETE FROM uctest WHERE CURRENT OF c; -- fail, cursor on wrong table
-- ERROR:  cursor "c" is not a simply updatable scan of table "uctest"
ROLLBACK;

-- 声明游标并尝试删除，预期失败
BEGIN;
DECLARE c CURSOR FOR SELECT * FROM tenk2 FOR SHARE;
-- DELETE FROM uctest WHERE CURRENT OF c; -- fail, cursor on wrong table
-- ERROR:  cursor "c" does not have a FOR UPDATE/SHARE reference to table "uctest"
ROLLBACK;

-- 声明游标并尝试删除，预期失败
BEGIN;
DECLARE c CURSOR FOR SELECT * FROM tenk1 JOIN tenk2 USING (unique1);
-- DELETE FROM tenk1 WHERE CURRENT OF c; -- fail, cursor is on a join
-- ERROR:  cursor "c" is not a simply updatable scan of table "tenk1"
ROLLBACK;

-- 声明游标并尝试删除，预期失败
BEGIN;
DECLARE c CURSOR FOR SELECT f1, count(*) FROM uctest GROUP BY f1;
-- DELETE FROM uctest WHERE CURRENT OF c; -- fail, cursor is on aggregation
-- ERROR:  cursor "c" is not a simply updatable scan of table "uctest"
ROLLBACK;

-- 声明游标并尝试删除，预期失败
BEGIN;
DECLARE c1 CURSOR FOR SELECT * FROM uctest;
-- DELETE FROM uctest WHERE CURRENT OF c1; -- fail, no current row
-- ERROR:  cursor "c1" is not positioned on a row
ROLLBACK;

-- 声明游标并尝试更新，预期失败
BEGIN;
DECLARE c1 CURSOR FOR SELECT MIN(f1) FROM uctest FOR UPDATE;
-- ERROR:  FOR UPDATE is not allowed with aggregate functions
ROLLBACK;

-- 创建视图并尝试删除，预期失败
CREATE TEMP VIEW ucview AS SELECT * FROM uctest;
CREATE RULE ucrule AS ON DELETE TO ucview DO INSTEAD DELETE FROM uctest WHERE f1 = OLD.f1;
BEGIN;
DECLARE c1 CURSOR FOR SELECT * FROM ucview;
FETCH FROM c1;
-- DELETE FROM ucview WHERE CURRENT OF c1; -- fail, views not supported
-- ERROR:  WHERE CURRENT OF on a view is not implemented
ROLLBACK;