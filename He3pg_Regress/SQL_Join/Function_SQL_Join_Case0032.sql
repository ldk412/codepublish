-- @testpoint: Regress, Function, SQL_Join, 测试列名错误的 JOIN
-- @owner: sunhuiying 
--step1: 创建临时表 t1 和 t3；expect: 成功
CREATE TEMP TABLE t1 (a INT, b INT);
CREATE TEMP TABLE t3 (x INT, y INT);

--step2: 插入数据；expect: 成功
INSERT INTO t1 VALUES (5, 10);
INSERT INTO t3 VALUES (5, 20);

--step3: 执行 JOIN 查询；expect: 报错 "column t1.x does not exist"
SELECT t1.x FROM t1 JOIN t3 ON (t1.a = t3.x);

--step4: 清理临时表；expect: 成功
DROP TABLE t1;
DROP TABLE t3;