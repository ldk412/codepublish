-- @testpoint: Regress, Function, DML_Updatable_views, 带有生成列的视图测试
-- @owner: sunhuiying 
-- step1: 创建表并插入数据; expect: 成功
CREATE TEMP TABLE base_tbl (id int, idplus1 int GENERATED ALWAYS AS (id + 1) STORED);

-- step2: 创建视图; expect: 成功
CREATE VIEW rw_view1 AS SELECT * FROM base_tbl;

-- step3: 插入数据到表和视图; expect: 成功
INSERT INTO base_tbl (id) VALUES (1);
INSERT INTO rw_view1 (id) VALUES (2);
INSERT INTO base_tbl (id, idplus1) VALUES (3, DEFAULT);
INSERT INTO rw_view1 (id, idplus1) VALUES (4, DEFAULT);

-- step4: 测试插入非法数据; expect: 成功
INSERT INTO base_tbl (id, idplus1) VALUES (5, 6); -- error
INSERT INTO rw_view1 (id, idplus1) VALUES (6, 7); -- error

-- 预期结果：插入失败，错误提示生成列值与手动插入的值冲突

-- step5: 查询表; expect: 插入的数据可见
SELECT * FROM base_tbl;

-- 预期结果：
-- id | idplus1
----+---------
-- 1 | 2
-- 2 | 3
-- 3 | 4
-- 4 | 5

-- step6: 更新表和视图数据; expect: 成功
UPDATE base_tbl SET id = 2000 WHERE id = 2;
UPDATE rw_view1 SET id = 3000 WHERE id = 3;

-- step7: 查询表; expect: 更新的数据可见
SELECT * FROM base_tbl;

-- 预期结果：
-- id   | idplus1
------ +---------
-- 1    | 2
-- 2000 | 2001
-- 3000 | 3001
-- 4    | 5

-- step8: 清理表和视图; expect: 成功
DROP VIEW rw_view1;
DROP TABLE base_tbl CASCADE;