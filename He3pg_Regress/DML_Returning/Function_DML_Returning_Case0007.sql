-- @testpoint: Regress, Function, DML_Returning, 视图和规则的 INSERT RETURNING
-- @owner: sunhuiying 
-- step1: 创建表和视图; expect: 成功
CREATE TEMP TABLE foo (f1 serial, f2 text, f3 int default 42);
CREATE TEMP VIEW voo AS SELECT f1, f2 FROM foo;

-- step2: 创建规则并插入数据; expect: 成功插入
CREATE OR REPLACE RULE voo_i AS ON INSERT TO voo DO INSTEAD
INSERT INTO foo VALUES (NEW.*, 57) RETURNING f1, f2;

-- step3: 测试插入并返回数据; expect: 插入成功并返回列
INSERT INTO voo VALUES (14, 'zoo2') RETURNING *;

-- 预期结果：
-- f1 |  f2  
-- ----+------
-- 14 | zoo2

-- step4: 清理资源; expect: 成功删除表
DROP VIEW voo;
DROP TABLE foo CASCADE ;
