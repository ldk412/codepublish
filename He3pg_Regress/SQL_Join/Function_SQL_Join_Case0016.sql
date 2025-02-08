-- @testpoint: Regress, Function, SQL_Join, Nested NATURAL FULL JOIN with Extra Columns 测试
-- @owner: sunhuiying 
--step1: 创建表；expect: 成功
CREATE TABLE t1 (name TEXT, n INTEGER);
CREATE TABLE t2 (name TEXT, n INTEGER);
CREATE TABLE t3 (name TEXT, n INTEGER);

--step2: 插入数据；expect: 成功
INSERT INTO t1 VALUES ('bb', 11);
INSERT INTO t2 VALUES ('bb', 12), ('cc', 22), ('ee', 42);
INSERT INTO t3 VALUES ('bb', 13), ('cc', 23), ('dd', 33);

--step3: 执行 Nested NATURAL FULL JOIN with Extra Columns；expect: 返回 Nested NATURAL FULL JOIN 的结果
SELECT * FROM (SELECT name, n as s1_n FROM t1) as s1 NATURAL FULL JOIN (SELECT * FROM (SELECT name, n as s2_n, 2 as s2_2 FROM t2) as s2 NATURAL FULL JOIN (SELECT name, n as s3_n FROM t3) as s3) ss2;

--step4: 清理表；expect: 成功
DROP TABLE t1, t2, t3;