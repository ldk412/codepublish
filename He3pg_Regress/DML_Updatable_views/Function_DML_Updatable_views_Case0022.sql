-- @testpoint: Regress, Function, DML_Updatable_views, 列默认值的设置
-- @owner: sunhuiying 
-- step1: 创建表并插入数据; expect: 成功
CREATE TEMP TABLE base_tbl (a int PRIMARY KEY, b text DEFAULT 'Unspecified', c serial);
INSERT INTO base_tbl VALUES (1, 'Row 1');
INSERT INTO base_tbl VALUES (2, 'Row 2');
INSERT INTO base_tbl VALUES (3);

-- step2: 创建视图并修改列默认值; expect: 成功
CREATE VIEW rw_view1 AS SELECT a AS aa, b AS bb FROM base_tbl;
ALTER VIEW rw_view1 ALTER COLUMN bb SET DEFAULT 'View default';

-- step3: 插入数据到视图; expect: 成功
INSERT INTO rw_view1 VALUES (4, 'Row 4');
INSERT INTO rw_view1 (aa) VALUES (5);

-- step4: 查询表; expect: 插入的数据可见
SELECT * FROM base_tbl;

-- step5: 清理表和视图; expect: 成功
DROP TABLE base_tbl CASCADE;
