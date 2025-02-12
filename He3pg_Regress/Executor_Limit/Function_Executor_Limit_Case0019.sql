-- @testpoint: Regress, Function, Executor_Limit, generate_series 与 ORDER BY 和 LIMIT 测试
-- @owner: sunhuiying 
--step1：创建表 tenk1；expect：成功
CREATE TABLE tenk1 (
    unique1 int,
    unique2 int,
    thousand int,
    tenthous int,
    stringu1 text
);

--step2：插入测试数据；expect：成功
INSERT INTO tenk1 (unique1, unique2, thousand, tenthous, stringu1) VALUES
(1, 1, 1000, 10000, 'a'), (2, 2, 2000, 20000, 'b'), (3, 3, 3000, 30000, 'c'),
(4, 4, 4000, 40000, 'd'), (5, 5, 5000, 50000, 'e');

--step3：查询 tenk1 表，ORDER BY unique2，LIMIT 7，包含 generate_series(1,10)；expect：返回7行数据
EXPLAIN (VERBOSE, COSTS OFF)
SELECT unique1, unique2, generate_series(1,10)
  FROM tenk1 ORDER BY unique2 LIMIT 7;

--step4：执行查询；expect：返回7行数据
SELECT unique1, unique2, generate_series(1,10)
  FROM tenk1 ORDER BY unique2 LIMIT 7;

--step5：清理环境；expect：成功
DROP TABLE tenk1;