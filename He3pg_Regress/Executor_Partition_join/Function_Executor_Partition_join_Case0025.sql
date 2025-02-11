-- @testpoint: Regress, Function, Executor_Partition_join, 空表左外连接查询
-- @owner: sunhuiying 
--step1：创建表 prt1 和 prt2；expect：成功
CREATE TABLE prt1 (a int, b int, c text);
CREATE TABLE prt2 (a int, b int, c text);

--step2：执行空表左外连接查询；expect：成功
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.b, t2.c FROM (SELECT * FROM prt1 WHERE a = 1 AND a = 2) t1 LEFT JOIN prt2 t2 ON t1.a = t2.b;

SELECT t1.a, t1.c, t2.b, t2.c FROM (SELECT * FROM prt1 WHERE a = 1 AND a = 2) t1 LEFT JOIN prt2 t2 ON t1.a = t2.b;

--step3：清理环境；expect：成功
DROP TABLE IF EXISTS prt1 CASCADE;
DROP TABLE IF EXISTS prt2 CASCADE;