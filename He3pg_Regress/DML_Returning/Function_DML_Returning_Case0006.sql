-- @testpoint: Regress, Function, DML_Returning, 继承表的 UPDATE RETURNING
-- @owner: sunhuiying
-- step1: 创建父表和继承表; expect: 成功
CREATE TEMP TABLE foo (f1 serial, f2 text, f3 int default 42);
CREATE TEMP TABLE foochild (fc int) INHERITS (foo);

-- step2: 插入数据到继承表并验证; expect: 插入成功
INSERT INTO foochild VALUES (123, 'child', 999, -123);
SELECT * FROM foo;

-- 预期结果：
-- f1 |  f2   | f3
-- -----+-------+-----
-- 123 | child | 999

-- step3: 更新父表数据; expect: 更新成功并返回所有列
ALTER TABLE foo ADD COLUMN f4 int8 DEFAULT 99;

-- step4: 验证继承表数据; expect: 更新成功
SELECT * FROM foochild;

-- 预期结果：
-- f1  |  f2   | f3 |  fc  | f4
-- -----+-------+-----+------+----
-- 123 | child | 999 | -123 | 99

-- step5: 更新数据并验证; expect: 更新成功
UPDATE foo SET f4 = f4 + f3 WHERE f4 = 99 RETURNING *;

-- 预期结果：
-- f1  |  f2   | f3 |  f4
-- -----+-------+-----+------
-- 123 | child | 999 | 1098

-- step6: 清理资源; expect: 成功删除表
DROP TABLE foo CASCADE;
