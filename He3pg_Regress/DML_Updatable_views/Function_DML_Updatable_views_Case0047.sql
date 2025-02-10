-- @testpoint: Regress, Function, DML_Updatable_views, INSTEAD OF 触发器与默认值
-- @owner: sunhuiying 
-- step1: 创建表和视图; expect: 成功
CREATE TEMP TABLE base_tab_def (a int, b text DEFAULT 'Table default',
                               c text DEFAULT 'Table default', d text, e text);

CREATE VIEW base_tab_def_view AS SELECT * FROM base_tab_def;

-- step2: 创建触发器函数; expect: 成功
CREATE FUNCTION base_tab_def_view_instrig_func()
RETURNS TRIGGER AS
$$
BEGIN
  INSERT INTO base_tab_def VALUES (NEW.a, NEW.b, NEW.c, NEW.d, NEW.e);
  RETURN NEW;
END;
$$
LANGUAGE plpgsql;

-- step3: 创建触发器; expect: 成功
CREATE TRIGGER base_tab_def_view_instrig INSTEAD OF INSERT ON base_tab_def_view
  FOR EACH ROW EXECUTE FUNCTION base_tab_def_view_instrig_func();

-- step4: 清空表; expect: 成功
TRUNCATE base_tab_def;

-- step5: 插入数据; expect: 成功
INSERT INTO base_tab_def VALUES (1);
INSERT INTO base_tab_def VALUES (2), (3);
INSERT INTO base_tab_def VALUES (4, DEFAULT, DEFAULT, DEFAULT, DEFAULT);
INSERT INTO base_tab_def VALUES (5, DEFAULT, DEFAULT, DEFAULT, DEFAULT),
                                (6, DEFAULT, DEFAULT, DEFAULT, DEFAULT);

INSERT INTO base_tab_def_view VALUES (11);
INSERT INTO base_tab_def_view VALUES (12), (13);
INSERT INTO base_tab_def_view VALUES (14, DEFAULT, DEFAULT, DEFAULT, DEFAULT);
INSERT INTO base_tab_def_view VALUES (15, DEFAULT, DEFAULT, DEFAULT, DEFAULT),
                                     (16, DEFAULT, DEFAULT, DEFAULT, DEFAULT);
INSERT INTO base_tab_def_view VALUES (17), (DEFAULT);

-- step6: 查询数据; expect: 成功
SELECT * FROM base_tab_def ORDER BY a;

-- 预期结果：
-- 插入的数据包含 NULL 值，而不是表的默认值

-- step7: 清理表、视图和触发器; expect: 成功
DROP TRIGGER base_tab_def_view_instrig ON base_tab_def_view;
DROP FUNCTION base_tab_def_view_instrig_func;
DROP VIEW base_tab_def_view;
DROP TABLE base_tab_def;