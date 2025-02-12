-- @testpoint: Regress, Function, DML_Updatable_views, DO ALSO 规则与默认值
-- @owner: sunhuiying 
-- step1: 创建表和视图; expect: 成功
CREATE TEMP TABLE base_tab_def (a int, b text DEFAULT 'Table default',
                               c text DEFAULT 'Table default', d text, e text);

CREATE VIEW base_tab_def_view AS SELECT * FROM base_tab_def;

-- step2: 创建规则; expect: 成功
CREATE RULE base_tab_def_view_ins_rule AS ON INSERT TO base_tab_def_view
  DO ALSO INSERT INTO base_tab_def VALUES (NEW.a, NEW.b, NEW.c, NEW.d, NEW.e);

-- step3: 清空表; expect: 成功
TRUNCATE base_tab_def;

-- step4: 插入数据; expect: 成功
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

-- step5: 查询数据; expect: 成功
SELECT * FROM base_tab_def ORDER BY a, c NULLS LAST;

-- 预期结果：
-- 插入的数据包含表的默认值和 NULL 值

-- step6: 清理表和视图; expect: 成功
DROP RULE base_tab_def_view_ins_rule ON base_tab_def_view;
DROP VIEW base_tab_def_view;
DROP TABLE base_tab_def;