-- @testpoint: Regress, Function, Aggregates
-- @owner: zhangwenlin 
-- 创建临时表 bitwise_test，成功
DROP TABLE IF EXISTS bitwise_test;

CREATE TEMPORARY TABLE bitwise_test(
  i2 INT2,
  i4 INT4,
  i8 INT8,
  i INTEGER,
  x INT2,
  y BIT(4)
);

-- 测试空表的位运算聚合，成功
SELECT
  BIT_AND(i2) AS "?",
  BIT_OR(i4)  AS "?"
FROM bitwise_test;

-- 插入数据到 bitwise_test 表，成功
-- 插入数据到 bitwise_test 表，成功
INSERT INTO bitwise_test (i2, i4, i8, i, x, y) VALUES
                                                   (1, 1, 1, 1, 1, B'0101'),
                                                   (3, 3, 3, NULL, 2, B'0100'),
                                                   (7, 7, 7, 3, 4, B'1100');

-- 测试位运算聚合函数，成功
SELECT
  BIT_AND(i2) AS "1",
  BIT_AND(i4) AS "1",
  BIT_AND(i8) AS "1",
  BIT_AND(i)  AS "?",
  BIT_AND(x)  AS "0",
  BIT_AND(y)  AS "0100",

  BIT_OR(i2)  AS "7",
  BIT_OR(i4)  AS "7",
  BIT_OR(i8)  AS "7",
  BIT_OR(i)   AS "?",
  BIT_OR(x)   AS "7",
  BIT_OR(y)   AS "1101"
FROM bitwise_test;