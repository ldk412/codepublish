-- @testpoint: Regress, Function, DML_Returning, INSERT RETURNING 使用子查询插入
-- @owner: sunhuiying
-- step0: 创建辅助表; expect: 成功
CREATE TEMP TABLE int8_tbl (q1 int);
CREATE TEMP TABLE int4_tbl (f1 int);

-- step0.1: 插入数据到辅助表; expect: 成功
INSERT INTO int8_tbl VALUES (223); -- 插入一些示例数据
INSERT INTO int4_tbl VALUES (NULL); -- 插入空值

-- step1: 创建临时表并插入初始数据; expect: 成功
CREATE TEMP TABLE foo (f1 serial, f2 text, f3 int default 42);

INSERT INTO foo (f2)
VALUES ('test'), ('more');

-- step2: 使用子查询插入新行并返回复杂表达式; expect: 插入成功并返回计算值
INSERT INTO foo
SELECT f1 + 10, f2, f3 + 99 FROM foo
RETURNING *, f1 + 112 IN (SELECT q1 FROM int8_tbl) AS subplan,
    EXISTS(SELECT * FROM int4_tbl) AS initplan;

-- 预期结果：返回插入的行数据，包含 subplan 和 initplan 的布尔值
-- f1 |  f2  | f3  | subplan | initplan
-- ----+------+-----+---------+----------
-- 11 | test | 141 | f       | t
-- 12 | more | 141 | f       | t

-- step3: 清理资源; expect: 成功删除表
DROP TABLE foo;
DROP TABLE int8_tbl;
DROP TABLE int4_tbl;