-- @testpoint: Regress, Function, DML_Returning, UPDATE RETURNING 和 DELETE RETURNING 使用 JOIN 操作
-- @owner: sunhuiying 
-- step1: 创建临时表和辅助表; expect: 成功
CREATE TEMP TABLE foo (f1 int, f2 text, f3 int);
INSERT INTO foo VALUES (1, 'test', 142), (2, 'more', 42);
CREATE TEMP TABLE int4_tbl (f1 int);
INSERT INTO int4_tbl VALUES (123456);

-- step2: 使用 JOIN 更新数据; expect: 更新成功并返回来自两个表的列
UPDATE foo
SET f3 = f3 * 2
FROM int4_tbl i
WHERE foo.f1 + 123455 = i.f1
RETURNING foo.*, i.f1 AS "i.f1";

-- 预期结果：返回更新的行数据，包含辅助表的列
-- f1 |  f2  | f3 |  i.f1
-- ----+------+----+--------
-- 1 | test | 84 | 123456

-- step3: 查询表，验证数据更新; expect: 成功
SELECT * FROM foo;

-- 预期结果：
-- f1 |  f2  | f3 
-- ----+------+----
-- 2 | more | 42
-- 1 | test | 84

-- step4: 使用 JOIN 删除数据; expect: 删除成功并返回来自两个表的列
DELETE FROM foo
USING int4_tbl i
WHERE foo.f1 + 123455 = i.f1
RETURNING foo.*, i.f1 AS "i.f1";

-- 预期结果：返回被删除的行数据，包含辅助表的列
-- f1 |  f2  | f3 |  i.f1
-- ----+------+----+--------
-- 1 | test | 84 | 123456

-- step5: 查询表，验证数据删除; expect: 成功
SELECT * FROM foo;

-- 预期结果：
-- f1 |  f2  | f3 
-- ----+------+----
-- 2 | more | 42

-- step6: 清理资源; expect: 成功删除表
DROP TABLE foo;
DROP TABLE int4_tbl;