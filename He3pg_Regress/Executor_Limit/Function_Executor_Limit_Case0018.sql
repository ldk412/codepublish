-- @testpoint: Regress, Function, Executor_Limit, volatile 函数与 ORDER BY 和 LIMIT 测试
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

--step3：创建临时序列 testseq；expect：成功
CREATE TEMP SEQUENCE testseq;

--step4：查询 tenk1 表，ORDER BY unique2，LIMIT 10，包含 nextval('testseq')；expect：返回10行数据
EXPLAIN (VERBOSE, COSTS OFF)
SELECT unique1, unique2, nextval('testseq')
  FROM tenk1 ORDER BY unique2 LIMIT 10;

--step5：执行查询；expect：返回10行数据
SELECT unique1, unique2, nextval('testseq')
  FROM tenk1 ORDER BY unique2 LIMIT 10;

--step6：查询 currval('testseq')；expect：返回当前值
SELECT currval('testseq');

--step7：清理序列
DROP SEQUENCE testseq;

--step8：清理环境；expect：成功
DROP TABLE tenk1;