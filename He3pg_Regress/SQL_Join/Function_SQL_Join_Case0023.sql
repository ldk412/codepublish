-- @testpoint: Regress, Function, SQL_Join, JOIN 子句可移动性测试
-- @owner: sunhuiying 
--step1: 创建临时表 tenk1 和相关表；expect: 成功
CREATE TEMP TABLE tenk1 (tenthous INT, stringu1 TEXT, unique1 INT, unique2 INT);
CREATE TEMP TABLE tenk1_bak (tenthous INT, stringu1 TEXT, unique1 INT, unique2 INT);
CREATE TEMP TABLE tenk1_bak2 (tenthous INT, stringu1 TEXT, unique1 INT, unique2 INT);

--step2: 插入测试数据；expect: 成功
INSERT INTO tenk1 (tenthous, stringu1, unique1, unique2) VALUES
(10, 'test1', 1, 100), (20, 'test2', 2, 200), (30, 'test3', 3, 300);
INSERT INTO tenk1_bak SELECT * FROM tenk1;
INSERT INTO tenk1_bak2 SELECT * FROM tenk1;

--step3: 查询数据；expect: 返回连接结果
SELECT count(*) FROM
  (SELECT t3.tenthous AS x1, coalesce(t1.stringu1, t2.stringu1) AS x2
   FROM tenk1 t1 LEFT JOIN tenk1 t2 ON t1.unique1 = t2.unique1
   JOIN tenk1 t3 ON t1.unique2 = t3.unique2) ss,
  tenk1 t4, tenk1 t5
WHERE t4.tenthous = t5.unique1 AND ss.x1 = t4.tenthous AND ss.x2 = t5.stringu1;

--step4: 清理临时表；expect: 成功
DROP TABLE tenk1;
DROP TABLE tenk1_bak;
DROP TABLE tenk1_bak2;