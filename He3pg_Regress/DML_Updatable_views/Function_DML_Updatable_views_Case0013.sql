-- @testpoint: Regress, Function, DML_Updatable_views, 使用规则的视图测试
-- @owner: sunhuiying 
-- step1: 创建表并插入数据; expect: 成功
CREATE TEMP TABLE base_tbl (a int PRIMARY KEY, b text DEFAULT 'Unspecified');
INSERT INTO base_tbl SELECT i, 'Row ' || i FROM generate_series(-2, 2) g(i);

-- step2: 创建不可更新的视图; expect: 成功
CREATE VIEW rw_view1 AS SELECT * FROM base_tbl WHERE a > 0 OFFSET 0;

-- step3: 创建规则; expect: 成功
CREATE RULE rw_view1_ins_rule AS ON INSERT TO rw_view1
  DO INSTEAD INSERT INTO base_tbl VALUES (NEW.a, NEW.b) RETURNING *;

CREATE RULE rw_view1_upd_rule AS ON UPDATE TO rw_view1
  DO INSTEAD UPDATE base_tbl SET b = NEW.b WHERE a = OLD.a RETURNING NEW.*;

CREATE RULE rw_view1_del_rule AS ON DELETE TO rw_view1
  DO INSTEAD DELETE FROM base_tbl WHERE a = OLD.a RETURNING OLD.*;

-- step4: 插入数据到视图; expect: 插入成功
INSERT INTO rw_view1 (a, b) VALUES (3, 'Row 3') RETURNING *;

-- step5: 更新视图数据; expect: 更新成功
UPDATE rw_view1 SET b = 'Updated' WHERE a = 3 RETURNING *;

-- step6: 删除视图数据; expect: 删除成功
DELETE FROM rw_view1 WHERE a = 3 RETURNING *;

-- step7: 清理表和视图; expect: 成功
DROP VIEW rw_view1;
DROP TABLE base_tbl;