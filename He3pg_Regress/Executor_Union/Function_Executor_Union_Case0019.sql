-- @testpoint: Regress, Function, Executor_Union
-- @owner: zhongshikang 
-- 检查 UNION 的安全下推，预期成功
explain (costs off)
SELECT * FROM
    (SELECT 1 AS t, 2 AS x
     UNION
     SELECT 2 AS t, 4 AS x) ss
WHERE x < 4
ORDER BY x;

SELECT * FROM
    (SELECT 1 AS t, 2 AS x
     UNION
     SELECT 2 AS t, 4 AS x) ss
WHERE x < 4
ORDER BY x;

explain (costs off)
SELECT * FROM
    (SELECT 1 AS t, generate_series(1,10) AS x
     UNION
     SELECT 2 AS t, 4 AS x) ss
WHERE x < 4
ORDER BY x;

SELECT * FROM
    (SELECT 1 AS t, generate_series(1,10) AS x
     UNION
     SELECT 2 AS t, 4 AS x) ss
WHERE x < 4
ORDER BY x;

explain (costs off)
SELECT * FROM
    (SELECT 1 AS t, (random()*3)::int AS x
     UNION
     SELECT 2 AS t, 4 AS x) ss
WHERE x > 3
ORDER BY x;

SELECT * FROM
    (SELECT 1 AS t, (random()*3)::int AS x
     UNION
     SELECT 2 AS t, 4 AS x) ss
WHERE x > 3
ORDER BY x;