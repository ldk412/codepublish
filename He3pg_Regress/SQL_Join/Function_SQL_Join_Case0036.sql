-- @testpoint: Regress, Function, SQL_Join, 外连接在反连接中的处理
-- @owner: sunhuiying 
--step1: 创建临时表 tt4x；expect: 成功
CREATE TEMP TABLE tt4x (c1 INT, c2 INT, c3 INT);

--step2: 插入数据；expect: 成功
INSERT INTO tt4x VALUES (1, 2, 3), (4, 5, 6), (7, 8, 9);

--step3: 查询计划；expect: 显示查询计划
EXPLAIN (COSTS OFF)
SELECT * FROM tt4x t1
WHERE NOT EXISTS (
    SELECT 1 FROM tt4x t2
    LEFT JOIN tt4x t3 ON t2.c3 = t3.c1
    LEFT JOIN (
        SELECT t5.c1 AS c1
        FROM tt4x t4 LEFT JOIN tt4x t5 ON t4.c2 = t5.c1
    ) a1 ON t3.c2 = a1.c1
    WHERE t1.c1 = t2.c2
);

--step4: 清理临时表；expect: 成功
DROP TABLE tt4x;