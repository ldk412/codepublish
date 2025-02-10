-- @testpoint: Regress, Function, DML_Updatable_views, 数组赋值与默认值
-- @owner: sunhuiying 
-- step1: 创建表; expect: 成功
CREATE TEMP TABLE base_tab (a serial, b int[], c text, d text DEFAULT 'Table default');

-- step2: 创建视图; expect: 成功
CREATE VIEW base_tab_view AS SELECT c, a, b FROM base_tab;

-- step3: 修改视图的默认值; expect: 成功
ALTER VIEW base_tab_view ALTER COLUMN c SET DEFAULT 'View default';

-- step4: 插入数据; expect: 成功
INSERT INTO base_tab_view (b[1], b[2], c, b[5], b[4], a, b[3])
VALUES (1, 2, DEFAULT, 5, 4, DEFAULT, 3),
       (10, 11, 'C value', 14, 13, 100, 12);

-- step5: 查询数据; expect: 成功
SELECT * FROM base_tab ORDER BY a;

-- 预期结果：
-- 插入的数据包含视图和表的默认值

-- step6: 清理表和视图; expect: 成功
DROP VIEW base_tab_view;
DROP TABLE base_tab;