-- @testpoint: Regress, Function, SQL_Join, 横向应用测试
-- @owner: sunhuiying 
--step1: 创建临时表 tenk1 和 int4_tbl；expect: 成功
CREATE TEMP TABLE tenk1 (
    unique1 INT PRIMARY KEY,
    unique2 INT,
    two INT
);
CREATE TEMP TABLE int4_tbl (f1 INT);

--step2: 插入数据；expect: 成功
INSERT INTO tenk1 VALUES (1, 9998, 2), (2, 9999, 3), (3, 10000, 5);
INSERT INTO int4_tbl VALUES (1), (2), (3);

--step3: 查询数据；expect: 返回 5000 行
SELECT unique2, x.*
FROM tenk1 a,
LATERAL (SELECT * FROM int4_tbl b WHERE f1 = a.unique1) x;

--step4: 清理临时表；expect: 成功
DROP TABLE tenk1;
DROP TABLE int4_tbl;