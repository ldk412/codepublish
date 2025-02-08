-- @testpoint: Regress, Function, SQL_Join, VALUES 和 LEFT JOIN 测试
-- @owner: sunhuiying 
--step1: 创建临时表；expect: 成功
CREATE TEMP TABLE temp_table1 (v1x INT, v1ys INT[]);
CREATE TEMP TABLE temp_table2 (v2x INT, v2y INT);

--step2: 插入数据；expect: 成功
INSERT INTO temp_table1 VALUES (1, ARRAY[10,20]), (2, ARRAY[20,30]);
INSERT INTO temp_table2 VALUES (1, 10), (2, 20);

--step3: 查询数据；expect: 返回 2 行
SELECT * FROM
(
    SELECT v1x, v1ys, v2x, v2y, u1y
    FROM temp_table1
    LEFT JOIN temp_table2 ON v2x = v1x
    LEFT JOIN unnest(v1ys) AS u1(u1y) ON u1y = v2y
) ss;

--step4: 清理临时表；expect: 成功
DROP TABLE temp_table1;
DROP TABLE temp_table2;