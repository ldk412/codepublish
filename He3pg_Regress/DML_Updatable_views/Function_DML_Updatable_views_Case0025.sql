-- @testpoint: Regress, Function, DML_Updatable_views, 多个数组列的更新
-- @owner: sunhuiying 
-- step1: 创建表并插入数据; expect: 成功
CREATE TEMP TABLE base_tbl (a int, arr int[]);
INSERT INTO base_tbl VALUES (1, ARRAY[2]), (3, ARRAY[4]);

-- step2: 创建视图; expect: 成功
CREATE VIEW rw_view1 AS SELECT * FROM base_tbl;

-- step3: 更新数组列; expect: 成功
UPDATE rw_view1 SET arr[1] = 42, arr[2] = 77 WHERE a = 3;

-- step4: 查询视图; expect: 更新的数据可见
SELECT * FROM rw_view1;

-- step5: 清理表和视图; expect: 成功
DROP TABLE base_tbl CASCADE;
