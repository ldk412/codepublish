-- @testpoint: Regress, Function, Executor_Limit, 变量 LIMIT 测试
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

--step3：查询 generate_series(1,10) 表，LIMIT 1 OFFSET s-1；expect：返回10行数据
SELECT
  (SELECT n
     FROM (VALUES (1)) AS x,
          (SELECT n FROM generate_series(1,10) AS n
             ORDER BY n LIMIT 1 OFFSET s-1) AS y) AS z
  FROM generate_series(1,10) AS s;
-- expect: 返回10行数据

--step4：清理环境；expect：成功
DROP TABLE tenk1;