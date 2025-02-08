-- @testpoint: Regress, Function, SQL_Join, 传播空值约束的子 JOIN 测试
-- @owner: sunhuiying 
--step1: 创建临时表 x 和 y；expect: 成功
CREATE TEMP TABLE x (x1 INT, x2 INT);
CREATE TEMP TABLE y (y1 INT, y2 INT);

--step2: 插入数据；expect: 成功
INSERT INTO x VALUES (1,11), (2,22), (3,NULL), (4,44), (5,NULL);
INSERT INTO y VALUES (1,111), (2,222), (3,333), (4,NULL);

--step3: 查询表 x；expect: 返回所有行
SELECT * FROM x;

--step4: 查询表 y；expect: 返回所有行
SELECT * FROM y;

--step5: 执行 LEFT JOIN (x2 IS NOT NULL)；expect: 返回 x2 不为 NULL 的行
SELECT * FROM x LEFT JOIN y ON (x1 = y1 AND x2 IS NOT NULL);

--step6: 执行 LEFT JOIN (y2 IS NOT NULL)；expect: 返回 y2 不为 NULL 的行
SELECT * FROM x LEFT JOIN y ON (x1 = y1 AND y2 IS NOT NULL);

--step7: 清理临时表；expect: 成功
DROP TABLE x;
DROP TABLE y;