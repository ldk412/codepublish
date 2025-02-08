-- @testpoint: Regress, Function, SQL_Join, LATERAL 与 VALUES 的测试
-- @owner: sunhuiying 
--step1: 创建临时表 tenk1；expect: 成功
CREATE TEMP TABLE tenk1 (
                            unique1 INT,
                            unique2 INT,
                            thousand INT,
                            ten INT,
                            hundred INT,
                            twothousand INT
);

--step2: 插入数据；expect: 成功
INSERT INTO tenk1 VALUES (1, 2838, 1000, 10, 100, 1);

--step3: 查询数据；expect: 返回正确的行数
SELECT count(*)
FROM tenk1 a
         INNER JOIN LATERAL (VALUES (a.unique1), (-1)) ss(x) ON a.unique2 = ss.x;

--step4: 清理临时表；expect: 成功
DROP TABLE tenk1;