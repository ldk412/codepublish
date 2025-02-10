-- @testpoint: Regress, Function, DML_Updatable_views, 表中带有触发器的视图
-- @owner: sunhuiying 
-- step1: 创建表并插入数据; expect: 成功
CREATE TEMP TABLE base_tbl (a int PRIMARY KEY, b text DEFAULT 'Unspecified');
INSERT INTO base_tbl VALUES (1, 'Row 1');
INSERT INTO base_tbl VALUES (2, 'Row 2');

-- step2: 创建触发器函数; expect: 成功
CREATE FUNCTION rw_view1_trig_fn()
RETURNS trigger AS
$$
BEGIN
  IF TG_OP = 'INSERT' THEN
    UPDATE base_tbl SET b = NEW.b WHERE a = 1;
    RETURN NULL;
  END IF;
  RETURN NULL;
END;
$$
LANGUAGE plpgsql;

-- step3: 创建触发器; expect: 成功
CREATE TRIGGER rw_view1_ins_trig AFTER INSERT ON base_tbl
  FOR EACH ROW EXECUTE FUNCTION rw_view1_trig_fn();

-- step4: 创建视图; expect: 成功
CREATE VIEW rw_view1 AS SELECT a AS aa, b AS bb FROM base_tbl;

-- step5: 插入数据到视图; expect: 成功
INSERT INTO rw_view1 VALUES (3, 'Row 3');

-- step6: 查询表; expect: 插入的数据可见
SELECT * FROM base_tbl;

-- step7: 清理表、视图和触发器; expect: 成功
DROP VIEW rw_view1;
DROP TRIGGER rw_view1_ins_trig ON base_tbl;
DROP FUNCTION rw_view1_trig_fn();
DROP TABLE base_tbl;