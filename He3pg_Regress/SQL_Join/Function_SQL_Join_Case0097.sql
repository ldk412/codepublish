-- @testpoint: Regress, Function, SQL_Join, LATERAL 引用在多级继承层次结构中的传播
-- @owner: sunhuiying 
--step1: 创建分区表 join_pt1 和 join_ut1；expect: 成功
CREATE TABLE join_pt1 (a INT, b INT, c VARCHAR) PARTITION BY RANGE(a);
CREATE TABLE join_pt1p1 PARTITION OF join_pt1 FOR VALUES FROM (0) TO (100) PARTITION BY RANGE(b);
CREATE TABLE join_pt1p2 PARTITION OF join_pt1 FOR VALUES FROM (100) TO (200);
CREATE TABLE join_pt1p1p1 PARTITION OF join_pt1p1 FOR VALUES FROM (0) TO (100);

--step2: 插入数据；expect: 成功
INSERT INTO join_pt1 VALUES (1, 1, 'x'), (101, 101, 'y');
CREATE TABLE join_ut1 (a INT, b INT, c VARCHAR);
INSERT INTO join_ut1 VALUES (101, 101, 'y'), (2, 2, 'z');

--step3: 查询数据；expect: 返回 2 行
SELECT t1.b, ss.phv 
FROM join_ut1 t1 
LEFT JOIN LATERAL (
    SELECT t2.a AS t2a, t3.a AS t3a, LEAST(t1.a, t2.a, t3.a) AS phv
    FROM join_pt1 t2 
    JOIN join_ut1 t3 ON t2.a = t3.b
) ss ON t1.a = ss.t2a 
ORDER BY t1.a;

--step4: 清理表；expect: 成功
DROP TABLE join_pt1;
DROP TABLE join_ut1;