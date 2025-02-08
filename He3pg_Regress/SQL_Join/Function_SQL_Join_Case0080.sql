-- @testpoint: Regress, Function, SQL_Join, 常量推送测试
-- @owner: sunhuiying 
--step1: 创建临时表 int4_tbl 和 tenk1；expect: 成功
CREATE TEMP TABLE int4_tbl (f1 INT);
CREATE TEMP TABLE tenk1 (
    unique1 INT PRIMARY KEY,
    unique2 INT,
    thousand INT
);

--step2: 插入数据；expect: 成功
INSERT INTO int4_tbl VALUES (0), (123), (44), (2);
INSERT INTO tenk1 VALUES (0, 0, 0), (41, 41, 1000), (42, 43, 2000);

--step3: 查询数据；expect: 返回 6 行
SELECT * FROM int4_tbl a LEFT JOIN tenk1 b ON f1 = unique2 WHERE f1 = 0;

--step4: 查询数据；expect: 返回 2 行
SELECT * FROM tenk1 a FULL JOIN tenk1 b USING (unique2) WHERE unique2 = 42;

--step5: 清理临时表；expect: 成功
DROP TABLE int4_tbl;
DROP TABLE tenk1;