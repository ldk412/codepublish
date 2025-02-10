-- @testpoint: Regress, Function, DML_Updatable_views, ON CONFLICT DO UPDATE 权限检查
-- @owner: sunhuiying 
-- step1: 创建用户; expect: 成功
CREATE USER regress_view_user1;
CREATE USER regress_view_user2;

-- step2: 创建表和视图; expect: 成功
SET SESSION AUTHORIZATION regress_view_user1;
CREATE TEMP TABLE base_tbl (a int UNIQUE, b text, c float);
INSERT INTO base_tbl VALUES (1, 'xxx', 1.0);
CREATE VIEW rw_view1 AS SELECT b AS bb, c AS cc, a AS aa FROM base_tbl;

-- step3: 授予权限; expect: 成功
GRANT SELECT (aa, bb) ON rw_view1 TO regress_view_user2;
GRANT INSERT ON rw_view1 TO regress_view_user2;
GRANT UPDATE (bb) ON rw_view1 TO regress_view_user2;

-- step4: 测试 `ON CONFLICT DO UPDATE`; expect: 成功
SET SESSION AUTHORIZATION regress_view_user2;
INSERT INTO rw_view1 VALUES ('yyy', 2.0, 1)
ON CONFLICT (aa) DO UPDATE SET bb = excluded.cc; -- Not allowed
INSERT INTO rw_view1 VALUES ('yyy', 2.0, 1)
ON CONFLICT (aa) DO UPDATE SET bb = rw_view1.cc; -- Not allowed
INSERT INTO rw_view1 VALUES ('yyy', 2.0, 1)
ON CONFLICT (aa) DO UPDATE SET bb = excluded.bb; -- OK
INSERT INTO rw_view1 VALUES ('zzz', 2.0, 1)
ON CONFLICT (aa) DO UPDATE SET bb = rw_view1.bb || 'xxx'; -- OK
INSERT INTO rw_view1 VALUES ('zzz', 2.0, 1)
ON CONFLICT (aa) DO UPDATE SET cc = 3.0; -- Not allowed

RESET SESSION AUTHORIZATION;
SELECT * FROM base_tbl;

-- step5: 修改权限; expect: 成功
SET SESSION AUTHORIZATION regress_view_user1;
GRANT SELECT (a, b) ON base_tbl TO regress_view_user2;
GRANT INSERT (a, b) ON base_tbl TO regress_view_user2;
GRANT UPDATE (a, b) ON base_tbl TO regress_view_user2;

-- step6: 创建视图并测试; expect: 成功
SET SESSION AUTHORIZATION regress_view_user2;
CREATE VIEW rw_view2 AS SELECT b AS bb, c AS cc, a AS aa FROM base_tbl;
INSERT INTO rw_view2 (aa, bb) VALUES (1, 'xxx')
ON CONFLICT (aa) DO UPDATE SET bb = excluded.bb; -- Not allowed

CREATE VIEW rw_view3 AS SELECT b AS bb, a AS aa FROM base_tbl;
INSERT INTO rw_view3 (aa, bb) VALUES (1, 'xxx')
ON CONFLICT (aa) DO UPDATE SET bb = excluded.bb; -- OK

RESET SESSION AUTHORIZATION;
SELECT * FROM base_tbl;

-- step7: 测试嵌套视图; expect: 成功
SET SESSION AUTHORIZATION regress_view_user2;
CREATE VIEW rw_view4 AS SELECT aa, bb, cc FROM rw_view1;
INSERT INTO rw_view4 (aa, bb) VALUES (1, 'yyy')
ON CONFLICT (aa) DO UPDATE SET bb = excluded.bb; -- Not allowed

CREATE VIEW rw_view5 AS SELECT aa, bb FROM rw_view1;
INSERT INTO rw_view5 (aa, bb) VALUES (1, 'yyy')
ON CONFLICT (aa) DO UPDATE SET bb = excluded.bb; -- OK

RESET SESSION AUTHORIZATION;
SELECT * FROM base_tbl;

-- step8: 清理用户、表和视图; expect: 成功
DROP VIEW rw_view5;
DROP VIEW rw_view4;
DROP VIEW rw_view3;
DROP VIEW rw_view2;
DROP VIEW rw_view1;
DROP TABLE base_tbl;
DROP USER regress_view_user1;
DROP USER regress_view_user2;