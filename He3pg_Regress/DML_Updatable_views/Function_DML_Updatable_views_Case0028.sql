-- @testpoint: Regress, Function, DML_Updatable_views, 继承表的视图测试
-- @owner: sunhuiying 
-- step1: 创建继承表; expect: 成功
CREATE TEMP TABLE base_tbl_parent (a int);
CREATE TEMP TABLE base_tbl_child (CHECK (a > 0)) INHERITS (base_tbl_parent);

-- step2: 插入数据到继承表; expect: 成功
INSERT INTO base_tbl_parent SELECT * FROM generate_series(-8, -1);
INSERT INTO base_tbl_child SELECT * FROM generate_series(1, 8);

-- step3: 创建视图; expect: 成功
CREATE VIEW rw_view1 AS SELECT * FROM base_tbl_parent;
CREATE VIEW rw_view2 AS SELECT * FROM ONLY base_tbl_parent;

-- step4: 查询视图; expect: 成功
SELECT * FROM rw_view1 ORDER BY a;
SELECT * FROM ONLY rw_view1 ORDER BY a;
SELECT * FROM rw_view2 ORDER BY a;

-- 预期结果：rw_view1 包含父表和子表的数据，rw_view2 仅包含父表的数据

-- step5: 测试插入数据到视图; expect: 成功
INSERT INTO rw_view1 VALUES (-100), (100);
INSERT INTO rw_view2 VALUES (-200), (200);

-- 预期结果：插入到 rw_view1 的数据会分发到父表和子表，插入到 rw_view2 的数据仅插入到父表

-- step6: 更新视图数据; expect: 成功
UPDATE rw_view1 SET a = a * 10 WHERE a IN (-1, 1); -- Should produce -10 and 10
UPDATE ONLY rw_view1 SET a = a * 10 WHERE a IN (-2, 2); -- Should produce -20 and 20
UPDATE rw_view2 SET a = a * 10 WHERE a IN (-3, 3); -- Should produce -30 only
UPDATE ONLY rw_view2 SET a = a * 10 WHERE a IN (-4, 4); -- Should produce -40 only

-- 预期结果：更新操作会根据视图的定义影响不同范围的数据

-- step7: 删除视图数据; expect: 成功
DELETE FROM rw_view1 WHERE a IN (-5, 5); -- Should delete -5 and 5
DELETE FROM ONLY rw_view1 WHERE a IN (-6, 6); -- Should delete -6 and 6
DELETE FROM rw_view2 WHERE a IN (-7, 7); -- Should delete -7 only
DELETE FROM ONLY rw_view2 WHERE a IN (-8, 8); -- Should delete -8 only

-- 预期结果：删除操作会根据视图的定义影响不同范围的数据

-- step8: 查询父表和子表; expect: 成功
SELECT * FROM ONLY base_tbl_parent ORDER BY a;
SELECT * FROM base_tbl_child ORDER BY a;

-- 预期结果：父表和子表的数据分别显示

-- step9: 创建其他表并测试更新; expect: 成功
CREATE TEMP TABLE other_tbl_parent (id int);
CREATE TEMP TABLE other_tbl_child () INHERITS (other_tbl_parent);
INSERT INTO other_tbl_parent VALUES (7), (200);
INSERT INTO other_tbl_child VALUES (8), (100);

EXPLAIN (costs off)
UPDATE rw_view1 SET a = a + 1000 FROM other_tbl_parent WHERE a = id;
UPDATE rw_view1 SET a = a + 1000 FROM other_tbl_parent WHERE a = id;

SELECT * FROM ONLY base_tbl_parent ORDER BY a;
SELECT * FROM base_tbl_child ORDER BY a;

-- step10: 清理表、视图和其他表; expect: 成功
DROP VIEW rw_view1;
DROP VIEW rw_view2;
DROP TABLE base_tbl_parent, base_tbl_child CASCADE;
DROP TABLE other_tbl_parent CASCADE;