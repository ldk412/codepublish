-- @testpoint: Regress, Function, DML_Returning, INSERT RETURNING 和基本表操作
-- @owner: sunhuiying 
-- step1: 创建临时表; expect: 成功
CREATE TEMP TABLE foo (f1 serial, f2 text, f3 int default 42);

-- step2: 执行带 RETURNING 的 INSERT 插入多行数据; expect: 插入成功并返回指定列
INSERT INTO foo (f2, f3)
VALUES ('test', DEFAULT), ('More', 11), (upper('more'), 7 + 9)
RETURNING *, f1 + f3 AS sum;

-- 预期结果：返回插入的三行数据，包含计算值 sum
-- f1 |  f2  | f3 | sum
-- ----+------+----+-----
-- 1 | test | 42 | 43
-- 2 | More | 11 | 13
-- 3 | MORE | 16 | 19

-- step3: 查询表，验证数据插入成功; expect: 查询到三行数据
SELECT * FROM foo;

-- 预期结果：
-- f1 |  f2  | f3
-- ----+------+----
-- 1 | test | 42
-- 2 | More | 11
-- 3 | MORE | 16

-- step4: 清理资源; expect: 成功删除表
DROP TABLE foo;