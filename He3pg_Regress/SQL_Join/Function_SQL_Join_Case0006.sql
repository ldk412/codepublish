-- @testpoint: Regress, Function, SQL_Join, Multiway Full Join 测试
-- @owner: sunhuiying 
--step1: 创建表；expect: 成功
CREATE TABLE t1 (name TEXT, n INTEGER);
CREATE TABLE t2 (name TEXT, n INTEGER);
CREATE TABLE t3 (name TEXT, n INTEGER);

--step2: 插入数据；expect: 成功
INSERT INTO t1 VALUES ('bb', 11);
INSERT INTO t2 VALUES ('bb', 12), ('cc', 22), ('ee', 42);
INSERT INTO t3 VALUES ('bb', 13), ('cc', 23), ('dd', 33);

--step3: 执行 Multiway Full Join 查询；expect: 返回所有匹配和不匹配的行
SELECT * FROM t1 FULL JOIN t2 USING (name) FULL JOIN t3 USING (name);

--step4: 清理表；expect: 成功
DROP TABLE t1, t2, t3;