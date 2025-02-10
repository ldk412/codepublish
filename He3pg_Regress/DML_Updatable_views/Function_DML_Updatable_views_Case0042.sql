-- @testpoint: Regress, Function, DML_Updatable_views, WITH CHECK OPTION 与分区表的行引用
-- @owner: sunhuiying 
-- step1: 创建分区表; expect: 成功
CREATE TEMP TABLE wcowrtest (a int) PARTITION BY LIST (a);
CREATE TEMP TABLE wcowrtest1 PARTITION OF wcowrtest FOR VALUES IN (1);

-- step2: 创建视图; expect: 成功
CREATE VIEW wcowrtest_v AS SELECT * FROM wcowrtest WHERE a = 2 WITH CHECK OPTION;

-- step3: 测试插入数据; expect: 失败（因为视图的 CHECK OPTION 限制了 a=2，但分区表中没有对应的分区）
INSERT INTO wcowrtest_v VALUES (1); -- 错误：违反了 CHECK OPTION

-- step4: 修改表结构; expect: 成功
ALTER TABLE wcowrtest ADD COLUMN b text;
CREATE TEMP TABLE wcowrtest2 (a int, b text) PARTITION BY LIST (a);
ALTER TABLE wcowrtest2 DROP COLUMN b; -- 删除列 b
--ALTER TABLE wcowrtest ATTACH PARTITION wcowrtest2 FOR VALUES IN (2);

-- step5: 创建辅助表; expect: 成功
CREATE TEMP TABLE sometable (a int, b text);
INSERT INTO sometable VALUES (1, 'a'), (2, 'b');

-- step6: 创建视图; expect: 成功
CREATE VIEW wcowrtest_v2 AS
SELECT r.*
FROM wcowrtest r
WHERE EXISTS (SELECT 1 FROM sometable s WHERE r.a = s.a)
        WITH CHECK OPTION;

-- step7: 测试插入数据; expect: 成功
INSERT INTO wcowrtest_v2 VALUES (2, 'no such row in sometable'); -- 错误：违反了 CHECK OPTION

-- step8: 清理表和视图; expect: 成功
DROP VIEW wcowrtest_v, wcowrtest_v2;
DROP TABLE wcowrtest, sometable;