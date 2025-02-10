-- @testpoint: Regress, Function, DML_Updatable_views, 带有触发器和 CHECK OPTION 的视图测试
-- @owner: sunhuiying 
-- step1: 创建表; expect: 成功
CREATE TEMP TABLE base_tbl (a int, b int);

-- step2: 创建触发器函数; expect: 成功
CREATE FUNCTION base_tbl_trig_fn()
RETURNS trigger AS
$$
BEGIN
  NEW.b := 10;
  RETURN NEW;
END;
$$
LANGUAGE plpgsql;

-- step3: 创建触发器; expect: 成功
CREATE TRIGGER base_tbl_trig BEFORE INSERT OR UPDATE ON base_tbl
  FOR EACH ROW EXECUTE FUNCTION base_tbl_trig_fn();

-- step4: 创建带有 `CHECK OPTION` 的视图; expect: 成功
CREATE VIEW rw_view1 AS SELECT * FROM base_tbl WHERE a < b WITH CHECK OPTION;

-- step5: 测试插入和更新数据; expect: 成功
INSERT INTO rw_view1 VALUES (5, 0); -- ok
INSERT INTO rw_view1 VALUES (15, 20); -- should fail
UPDATE rw_view1 SET a = 20, b = 30; -- should fail

-- 预期结果：触发器和 `CHECK OPTION` 的交互影响插入和更新操作

-- step6: 清理表、视图和触发器; expect: 成功
DROP VIEW rw_view1;
DROP TABLE base_tbl CASCADE;
DROP FUNCTION base_tbl_trig_fn();