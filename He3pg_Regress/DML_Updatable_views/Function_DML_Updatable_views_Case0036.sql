-- @testpoint: Regress, Function, DML_Updatable_views, WITH LOCAL CHECK OPTION 与 INSTEAD OF 规则
-- @owner: sunhuiying 
-- step1: 创建表; expect: 成功
CREATE TEMP TABLE base_tbl (a int);

-- step2: 创建视图; expect: 成功
CREATE VIEW rw_view1 AS SELECT a, 10 AS b FROM base_tbl;

-- step3: 创建规则; expect: 成功
CREATE RULE rw_view1_ins_rule AS ON INSERT TO rw_view1
  DO INSTEAD INSERT INTO base_tbl VALUES (NEW.a);

-- step4: 创建视图; expect: 成功
CREATE VIEW rw_view2 AS
  SELECT * FROM rw_view1 WHERE a > b WITH LOCAL CHECK OPTION;

-- step5: 测试插入数据; expect: 成功
INSERT INTO rw_view2 VALUES (2, 3); -- ok, but not in view
SELECT * FROM base_tbl;

-- 预期结果：
-- 插入成功，但不在视图中

-- step6: 清理表和视图; expect: 成功
DROP TABLE base_tbl CASCADE;
