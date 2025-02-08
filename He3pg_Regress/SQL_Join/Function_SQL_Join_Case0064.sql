-- @testpoint: Regress, Function, SQL_Join, 嵌套嵌套循环和占位符变量
-- @owner: sunhuiying 
--step1: 创建临时表 nt1、nt2 和 nt3；expect: 成功
CREATE TEMP TABLE nt1 (id INT PRIMARY KEY, a1 BOOLEAN, a2 BOOLEAN);
CREATE TEMP TABLE nt2 (id INT PRIMARY KEY, nt1_id INT, b1 BOOLEAN, b2 BOOLEAN, FOREIGN KEY (nt1_id) REFERENCES nt1(id));
CREATE TEMP TABLE nt3 (id INT PRIMARY KEY, nt2_id INT, c1 BOOLEAN, FOREIGN KEY (nt2_id) REFERENCES nt2(id));

--step2: 插入数据；expect: 成功
INSERT INTO nt1 VALUES (1, TRUE, TRUE), (2, TRUE, FALSE), (3, FALSE, FALSE);
INSERT INTO nt2 VALUES (1, 1, TRUE, TRUE), (2, 2, TRUE, FALSE), (3, 3, FALSE, FALSE);
INSERT INTO nt3 VALUES (1, 1, TRUE), (2, 2, FALSE), (3, 3, TRUE);

--step3: 查询数据；expect: 返回符合条件的行
SELECT nt3.id
FROM nt3 AS nt3
LEFT JOIN (
    SELECT nt2.*, (nt2.b1 AND ss1.a3) AS b3
    FROM nt2 AS nt2
    LEFT JOIN (
        SELECT nt1.*, (nt1.id IS NOT NULL) AS a3 FROM nt1
    ) AS ss1 ON ss1.id = nt2.nt1_id
) AS ss2 ON ss2.id = nt3.nt2_id
WHERE nt3.id = 1 AND ss2.b3;

--step4: 清理临时表；expect: 成功
DROP TABLE nt1 CASCADE;
DROP TABLE nt2 CASCADE;
DROP TABLE nt3 CASCADE;