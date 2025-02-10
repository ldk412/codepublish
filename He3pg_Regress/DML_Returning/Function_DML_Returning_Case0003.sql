-- @testpoint: Regress, Function, DML_Returning, DELETE RETURNING 和数据删除
-- @owner: sunhuiying 
-- step1: 创建临时表并插入初始数据; expect: 成功
CREATE TEMP TABLE foo (f1 serial, f2 text, f3 int default 42);

INSERT INTO foo (f2, f3)
VALUES ('test', 42), ('more', 42), ('more', 42);

-- step2: 执行带 RETURNING 的 DELETE 删除数据; expect: 删除成功并返回指定列
DELETE FROM foo WHERE f1 > 2
RETURNING f3, f2, f1, least(f1, f3);

-- 预期结果：返回被删除的行数据，以及 least 函数结果
-- f3 |  f2  | f1 | least
-- ----+------+----+-------
-- 42 | more | 3 | 3

-- step3: 查询表，验证数据删除成功; expect: 查询到剩余的两行数据
SELECT * FROM foo;

-- 预期结果：
-- f1 |  f2  | f3
-- ----+------+----
-- 1 | test | 42
-- 2 | more | 42

-- step4: 清理资源; expect: 成功删除表
DROP TABLE foo;