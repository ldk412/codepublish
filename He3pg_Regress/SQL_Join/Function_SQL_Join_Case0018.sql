-- @testpoint: Regress, Function, SQL_Join, 多重 LEFT JOIN 测试 (条件为 xx2 IS NOT NULL)
-- @owner: sunhuiying 
--step1: 创建临时表 x 和 y；expect: 成功
CREATE TEMP TABLE x (x1 INT, x2 INT);
CREATE TEMP TABLE y (y1 INT, y2 INT);

--step2: 插入数据；expect: 成功
INSERT INTO x VALUES (1,11), (2,22), (3,NULL), (4,44), (5,NULL);
INSERT INTO y VALUES (1,111), (2,222), (3,333), (4,NULL);

--step3: 执行多重 LEFT JOIN (xx2 IS NOT NULL)；expect: 返回符合条件的行
SELECT * FROM (x LEFT JOIN y ON (x1 = y1)) LEFT JOIN x xx(xx1,xx2)
ON (x1 = xx1 AND xx2 IS NOT NULL);

--step4: 清理临时表；expect: 成功
DROP TABLE x;
DROP TABLE y;