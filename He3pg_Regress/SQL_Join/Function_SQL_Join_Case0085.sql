-- @testpoint: Regress, Function, SQL_Join, 错误处理测试
-- @owner: sunhuiying
--step1: 创建临时表 tenk1 和 int4_tbl；expect: 成功
CREATE TEMP TABLE tenk1 (
    unique1 INT PRIMARY KEY,
    unique2 INT,
    thousand INT
);
CREATE TEMP TABLE int4_tbl (f1 INT);

--step2: 插入数据；expect: 成功
INSERT INTO int4_tbl VALUES (0), (123), (44), (2);
INSERT INTO tenk1 VALUES (0, 0, 0), (41, 41, 1000), (42, 43, 2000);

--step3: 查询数据；expect: 报错 "column reference is ambiguous"
SELECT * FROM
tenk1 x JOIN (int4_tbl x CROSS JOIN int4_tbl y) j ON unique1 = f1;

--step4: 清理临时表；expect: 成功
DROP TABLE tenk1;
DROP TABLE int4_tbl;