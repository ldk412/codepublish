-- @testpoint: Regress, Function, SQL_Join, INNER JOIN 子查询测试
-- @owner: sunhuiying 
--step1: 创建表；expect: 成功
CREATE TABLE t2 (name TEXT, n INTEGER);
CREATE TABLE t3 (name TEXT, n INTEGER);

--step2: 插入数据；expect: 成功
INSERT INTO t2 VALUES ('bb', 12), ('cc', 22), ('ee', 42);
INSERT INTO t3 VALUES ('bb', 13), ('cc', 23), ('dd', 33);

--step3: 执行 INNER JOIN 子查询；expect: 返回 INNER JOIN 的结果
SELECT * FROM (SELECT * FROM t2) as s2 INNER JOIN (SELECT * FROM t3) s3 USING (name);

--step4: 清理表；expect: 成功
DROP TABLE t2, t3;