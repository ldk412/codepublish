-- @testpoint: Regress, Function, DML_Returning, UPDATE RETURNING 和表数据更新
-- @owner: sunhuiying 
-- step1: 创建临时表并插入初始数据; expect: 成功
CREATE TEMP TABLE foo (f1 serial, f2 text, f3 int default 42);

INSERT INTO foo (f2, f3)
VALUES ('test', 42), ('More', 11), ('MORE', 16);

-- step2: 执行带 RETURNING 的 UPDATE 更新数据; expect: 更新成功并返回计算值
UPDATE foo SET f2 = lower(f2), f3 = DEFAULT
RETURNING *, f1 + f3 AS sum13;

-- 预期结果：返回更新后的三行数据，包含计算值 sum13
-- f1 |  f2  | f3 | sum13
-- ----+------+----+-------
-- 1 | test | 42 | 43
-- 2 | more | 42 | 44
-- 3 | more | 42 | 45

-- step3: 查询表，验证数据更新成功; expect: 查询到更新后的数据
SELECT * FROM foo;

-- 预期结果：
-- f1 |  f2  | f3
-- ----+------+----
-- 1 | test | 42
-- 2 | more | 42
-- 3 | more | 42

-- step4: 清理资源; expect: 成功删除表
DROP TABLE foo;