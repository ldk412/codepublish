-- @testpoint: Regress, Function, DML_Updatable_views, 测试视图的更新和删除操作
-- @owner: sunhuiying 
-- step1: 创建表并插入数据; expect: 成功
CREATE TEMP TABLE base_tbl (a int PRIMARY KEY, b text DEFAULT 'Unspecified');
INSERT INTO base_tbl SELECT i, 'Row ' || i FROM generate_series(-2, 2) g(i);

-- step2: 创建视图; expect: 成功
CREATE VIEW rw_view1 AS SELECT * FROM base_tbl WHERE a > 0 OFFSET 0;

-- step3: 创建触发器函数; expect: 成功
CREATE FUNCTION rw_view1_trig_fn()
RETURNS trigger AS
$$
BEGIN
  IF TG_OP = 'INSERT' THEN
    INSERT INTO base_tbl VALUES (NEW.a, NEW.b);
    RETURN NEW;
  ELSIF TG_OP = 'UPDATE' THEN
    UPDATE base_tbl SET b = NEW.b WHERE a = OLD.a;
    RETURN NEW;
  ELSIF TG_OP = 'DELETE' THEN
    DELETE FROM base_tbl WHERE a = OLD.a;
    RETURN OLD;
  END IF;
END;
$$
LANGUAGE plpgsql;

-- step4: 创建触发器; expect: 成功
CREATE TRIGGER rw_view1_ins_trig INSTEAD OF INSERT ON rw_view1
  FOR EACH ROW EXECUTE FUNCTION rw_view1_trig_fn();
CREATE TRIGGER rw_view1_upd_trig INSTEAD OF UPDATE ON rw_view1
  FOR EACH ROW EXECUTE FUNCTION rw_view1_trig_fn();
CREATE TRIGGER rw_view1_del_trig INSTEAD OF DELETE ON rw_view1
  FOR EACH ROW EXECUTE FUNCTION rw_view1_trig_fn();

-- step5: 测试更新和删除操作; expect: 成功
UPDATE rw_view1 SET b = 'Updated' WHERE a = 3 RETURNING *;
DELETE FROM rw_view1 WHERE a = 3 RETURNING *;

-- step6: 查询表; expect: 更新和删除的数据可见
SELECT * FROM base_tbl;

-- step7: 清理表和视图; expect: 成功
DROP VIEW rw_view1;
DROP TABLE base_tbl;
DROP FUNCTION rw_view1_trig_fn();