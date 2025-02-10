-- @testpoint: Regress, Function, DML_Returning, UPDATE RETURNING 使用子查询和表别名
-- @owner: sunhuiying 
-- step0: 创建辅助表; expect: 成功
CREATE TEMP TABLE int8_tbl (q2 int);

-- step0.1: 插入数据到辅助表; expect: 成功
INSERT INTO int8_tbl VALUES (123); -- 插入与 foo 表 f1 列匹配的值

-- step1: 创建临时表; expect: 成功
CREATE TEMP TABLE foo (f1 int, f2 text, f3 int);

-- step2: 插入初始数据; expect: 成功
INSERT INTO foo VALUES (123, 'child', 999);

-- step3: 更新数据并使用表别名和子查询; expect: 更新成功并返回数据
UPDATE foo AS bar
SET f3 = f3 * 2
FROM int8_tbl i
WHERE bar.f1 = i.q2
RETURNING bar.*;

-- 预期结果：返回更新后的行数据
-- f1  |  f2   |  f3
-- -----+-------+------
-- 123 | child | 1998

-- step4: 清理资源; expect: 成功删除表
DROP TABLE foo;
DROP TABLE int8_tbl;