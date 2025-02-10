-- @testpoint: Regress, Function, DML_Updatable_views, 视图和表的默认值
-- @owner: sunhuiying 
-- step1: 创建表; expect: 成功
CREATE TEMP TABLE base_tab_def (a int, b text DEFAULT 'Table default',
                               c text DEFAULT 'Table default', d text, e text);

-- step2: 创建视图; expect: 成功
CREATE VIEW base_tab_def_view AS SELECT * FROM base_tab_def;

-- step3: 修改视图的默认值; expect: 成功
ALTER VIEW base_tab_def_view ALTER COLUMN b SET DEFAULT 'View default';
ALTER VIEW base_tab_def_view ALTER COLUMN d SET DEFAULT 'View default';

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
SELECT * FROM base_tab_def ORDER BY a;

-- 预期结果：
-- 插入的数据包含表和视图的默认值

-- step6: 清理表和视图; expect: 成功
DROP VIEW base_tab_def_view;
DROP TABLE base_tab_def;