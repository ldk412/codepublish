-- @testpoint: Regress, Function, SQL_Join, 测试继承表的 JOIN
-- @owner: sunhuiying 
--step1: 创建临时表 t2 和 t2a；expect: 成功
CREATE TEMP TABLE t1 (a INT, b INT);
CREATE TEMP TABLE t2 () INHERITS (t1);

--step2: 插入数据；expect: 成功
INSERT INTO t1 VALUES (200, 2000);
INSERT INTO t2 VALUES (200, 2001);

--step3: 查询 t1 和 t2 的 LEFT JOIN；expect: 返回连接结果
SELECT * FROM t1 LEFT JOIN t2 ON (t1.a = t2.a);

--step4: 清理临时表；expect: 成功
DROP TABLE t1 CASCADE ;
