-- @testpoint: Regress, Function, DML_Updatable_views, WITH LOCAL CHECK OPTION 与 INSTEAD OF 触发器
-- @owner: sunhuiying 
-- step1: 创建表; expect: 成功
CREATE TEMP TABLE base_tbl (a int, b int);

-- step2: 创建视图; expect: 成功
CREATE VIEW rw_view1 AS SELECT a FROM base_tbl WHERE a < b;

-- step3: 创建触发器函数; expect: 成功
CREATE FUNCTION rw_view1_trig_fn()
RETURNS trigger AS
$$
BEGIN
  IF TG_OP = 'INSERT' THEN
    INSERT INTO base_tbl VALUES (NEW.a, 10);
    RETURN NEW;
  ELSIF TG_OP = 'UPDATE' THEN
    UPDATE base_tbl SET a = NEW.a WHERE a = OLD.a;
    RETURN NEW;
  ELSIF TG_OP = 'DELETE' THEN
    DELETE FROM base_tbl WHERE a = OLD.a;
    RETURN OLD;
  END IF;
END;
$$
LANGUAGE plpgsql;

-- step4: 创建触发器; expect: 成功
CREATE TRIGGER rw_view1_trig
  INSTEAD OF INSERT OR UPDATE OR DELETE ON rw_view1
  FOR EACH ROW EXECUTE FUNCTION rw_view1_trig_fn();

-- step5: 创建视图; expect: 成功
CREATE VIEW rw_view2 AS
  SELECT * FROM rw_view1 WHERE a > 0 WITH LOCAL CHECK OPTION;

-- step6: 测试插入数据; expect: 成功
INSERT INTO rw_view2 VALUES (-5); -- should fail
INSERT INTO rw_view2 VALUES (5); -- ok
INSERT INTO rw_view2 VALUES (50); -- ok, but not in view
UPDATE rw_view2 SET a = a - 10; -- should fail
SELECT * FROM base_tbl;

-- 预期结果：
-- 插入 -5 失败，插入 5 和 50 成功，更新失败
-- base_tbl 包含 a=5 和 a=50 的行

-- step7: 修改视图 `CHECK OPTION`; expect: 成功
ALTER VIEW rw_view2 SET (check_option = cascaded);

-- step8: 测试插入数据; expect: 成功
INSERT INTO rw_view2 VALUES (100); -- ok, but not in view
UPDATE rw_view2 SET a = 200 WHERE a = 5; -- ok, but not in view
SELECT * FROM base_tbl;

-- 预期结果：
-- 插入 100 和更新 a=5 到 a=200 成功，但不在视图中

-- step9: 删除触发器并创建规则; expect: 成功
DROP TRIGGER rw_view1_trig ON rw_view1;
CREATE RULE rw_view1_ins_rule AS ON INSERT TO rw_view1
  DO INSTEAD INSERT INTO base_tbl VALUES (NEW.a, 10);
CREATE RULE rw_view1_upd_rule AS ON UPDATE TO rw_view1
  DO INSTEAD UPDATE base_tbl SET a = NEW.a WHERE a = OLD.a;

-- step10: 测试插入数据; expect: 成功
INSERT INTO rw_view2 VALUES (-10); -- ok, but not in view
INSERT INTO rw_view2 VALUES (5); -- ok
INSERT INTO rw_view2 VALUES (20); -- ok, but not in view
UPDATE rw_view2 SET a = 30 WHERE a = 5; -- ok, but not in view
INSERT INTO rw_view2 VALUES (5); -- ok
UPDATE rw_view2 SET a = -5 WHERE a = 5; -- ok, but not in view
SELECT * FROM base_tbl;

-- 预期结果：
-- 插入和更新操作成功，但不在视图中

-- step11: 清理表、视图和函数; expect: 成功
DROP TABLE base_tbl CASCADE;
DROP FUNCTION rw_view1_trig_fn();