-- @testpoint: Regress, Function, SQL_Join, Triple NATURAL INNER JOIN 测试
-- @owner: sunhuiying 
--step1: 创建表；expect: 成功
CREATE TABLE t1 (name TEXT, n INTEGER);
CREATE TABLE t2 (name TEXT, n INTEGER);
CREATE TABLE t3 (name TEXT, n INTEGER);

--step2: 插入数据；expect: 成功
INSERT INTO t1 VALUES ('bb', 11);
INSERT INTO t2 VALUES ('bb', 12), ('cc', 22), ('ee', 42);
INSERT INTO t3 VALUES ('bb', 13), ('cc', 23), ('dd', 33);

--step3: 执行 Triple NATURAL INNER JOIN；expect: 返回 Triple NATURAL INNER JOIN 的结果
SELECT * FROM (SELECT name, n as s1_n, 1 as s1_1 FROM t1) as s1 NATURAL INNER JOIN (SELECT name, n as s2_n, 2 as s2_2 FROM t2) as s2 NATURAL INNER JOIN (SELECT name, n as s3_n, 3 as s3_2 FROM t3) s3;

--step4: 清理表；expect: 成功
DROP TABLE t1, t2, t3;