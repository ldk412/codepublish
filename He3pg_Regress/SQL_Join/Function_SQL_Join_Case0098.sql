-- @testpoint: Regress, Function, SQL_Join, 外键连接估计在外部连接中的表现
-- @owner: sunhuiying 
--step1: 创建表 fkest 和 fkest1；expect: 成功
BEGIN;
CREATE TABLE fkest (a INT, b INT, c INT UNIQUE, PRIMARY KEY(a, b));
CREATE TABLE fkest1 (a INT, b INT, PRIMARY KEY(a, b));

--step2: 插入数据；expect: 成功
INSERT INTO fkest SELECT x/10, x%10, x FROM generate_series(1, 1000) x;
INSERT INTO fkest1 SELECT x/10, x%10 FROM generate_series(1, 1000) x;

--step3: 添加外键约束；expect: 成功
ALTER TABLE fkest1
ADD CONSTRAINT fkest1_a_b_fkey FOREIGN KEY (a, b) REFERENCES fkest;

--step4: 分析表；expect: 成功
ANALYZE fkest;
ANALYZE fkest1;

--step5: 查询数据；expect: 返回 1 行
EXPLAIN (COSTS OFF)
SELECT *
FROM fkest f
LEFT JOIN fkest1 f1 ON f.a = f1.a AND f.b = f1.b
LEFT JOIN fkest1 f2 ON f.a = f2.a AND f.b = f2.b
LEFT JOIN fkest1 f3 ON f.a = f3.a AND f.b = f3.b
WHERE f.c = 1;

--step6: 回滚事务；expect: 成功
ROLLBACK;