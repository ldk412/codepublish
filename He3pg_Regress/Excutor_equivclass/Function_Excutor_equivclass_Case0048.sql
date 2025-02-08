-- @testpoint: Regress, Function, Excutor_equivclass
-- @owner: jikang 
-- 预期结果：执行成功，返回查询计划
EXPLAIN (COSTS OFF)
  SELECT * FROM ec1,
    (SELECT ff + 1 AS x FROM
       (SELECT ff + 2 AS ff FROM ec1
        UNION ALL
        SELECT ff + 3 AS ff FROM ec1) ss0
     UNION ALL
     SELECT ff + 4 AS x FROM ec1) AS ss1,
    (SELECT ff + 1 AS x FROM
       (SELECT ff + 2 AS ff FROM ec1
        UNION ALL
        SELECT ff + 3 AS ff FROM ec1) ss0
     UNION ALL
     SELECT ff + 4 AS x FROM ec1) AS ss2
  WHERE ss1.x = ec1.f1 AND ss1.x = ss2.x AND ec1.ff = 42::int8;