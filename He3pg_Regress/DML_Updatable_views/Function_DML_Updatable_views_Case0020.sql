-- @testpoint: Regress, Function, DML_Updatable_views, 测试视图的权限检查
-- @owner: sunhuiying 
-- @testpoint: Regress, Function, DML_Updatable_views, 测试视图的权限检查
-- @owner: sunhuiying

-- step1: 创建用户; expect: 成功
CREATE USER regress_view_user1;
CREATE USER regress_view_user2;

-- step2: 创建表并插入数据; expect: 成功
SET SESSION AUTHORIZATION regress_view_user1;
CREATE TEMP TABLE base_tbl (a int, b text, c float);
INSERT INTO base_tbl VALUES (1, 'Row 1', 1.0);

-- step3: 创建视图; expect: 成功
CREATE VIEW rw_view1 AS SELECT b AS bb, c AS cc, a AS aa FROM base_tbl;

-- step4: 授予权限; expect: 成功
GRANT SELECT ON base_tbl TO regress_view_user2;
GRANT SELECT ON rw_view1 TO regress_view_user2;
GRANT UPDATE (a, c) ON base_tbl TO regress_view_user2;
GRANT UPDATE (bb, cc) ON rw_view1 TO regress_view_user2;

-- step5: 切换用户并测试权限; expect: 成功
SET SESSION AUTHORIZATION regress_view_user2;
SELECT * FROM base_tbl; -- ok
SELECT * FROM rw_view1; -- ok

-- step6: 测试插入和更新操作; expect: 部分操作失败
INSERT INTO base_tbl VALUES (2, 'Row 2', 2.0); -- 失败（无INSERT权限）
INSERT INTO rw_view1 VALUES ('Row 2', 2.0, 2); -- 失败（无INSERT权限）
UPDATE base_tbl SET a = a, c = c; -- 成功（有列级权限）
UPDATE base_tbl SET b = b; -- 失败（无b列权限）
UPDATE rw_view1 SET bb = bb, cc = cc; -- 成功（映射到基础表的a,c列）
UPDATE rw_view1 SET aa = aa; -- 失败（无aa列权限）

-- step7: 清理环境; expect: 成功
-- 切换回超级用户或具有权限的用户
RESET SESSION AUTHORIZATION;
-- 删除视图和表（需要由所有者执行）
DROP VIEW IF EXISTS rw_view1;
DROP TABLE IF EXISTS base_tbl;
-- 删除用户（需要由超级用户执行）
DROP USER IF EXISTS regress_view_user1;
DROP USER IF EXISTS regress_view_user2;