-- @testpoint: Regress, Function, SQL_Join, SELECT 和 JOIN 的测试
-- @owner: sunhuiying 
--step1: 查询数据；expect: 返回 1 行
SELECT * FROM
  (SELECT 1 AS key1) sub1
  LEFT JOIN
  (SELECT sub3.key3, sub4.value2, COALESCE(sub4.value2, 66) AS value3 FROM
    (SELECT 1 AS key3) sub3
    LEFT JOIN
    (SELECT sub5.key5, COALESCE(sub6.value1, 1) AS value2 FROM
      (SELECT 1 AS key5) sub5
      LEFT JOIN
      (SELECT 2 AS key6, 42 AS value1) sub6
      ON sub5.key5 = sub6.key6
    ) sub4
    ON sub4.key5 = sub3.key3
  ) sub2
  ON sub1.key1 = sub2.key3;

--step4: 查询数据；expect: 返回 1 行
SELECT * FROM
  (SELECT 1 AS key1) sub1
  LEFT JOIN
  (SELECT sub3.key3, value2, COALESCE(value2, 66) AS value3 FROM
    (SELECT 1 AS key3) sub3
    LEFT JOIN
    (SELECT sub5.key5, COALESCE(sub6.value1, 1) AS value2 FROM
      (SELECT 1 AS key5) sub5
      LEFT JOIN
      (SELECT 2 AS key6, 42 AS value1) sub6
      ON sub5.key5 = sub6.key6
    ) sub4
    ON sub4.key5 = sub3.key3
  ) sub2
  ON sub1.key1 = sub2.key3;

