-- @testpoint: Regress, Function, SQL_Join, DELETE 使用单个表
-- @owner: sunhuiying 
--step1: 创建临时表 t1 和 t3；expect: 成功
CREATE TEMP TABLE t1 (a INT, b INT);
CREATE TEMP TABLE t3 (x INT, y INT);

--step2: 插入数据；expect: 成功
INSERT INTO t1 VALUES (5, 10), (15, 20), (100, 100), (200, 1000);
INSERT INTO t3 VALUES (5, 20), (6, 7), (7, 8), (500, 100);

--step3: 执行 DELETE 操作；expect: 删除 t3 中 x 等于 t1.a 的行
DELETE FROM t3 USING t1 table1 WHERE t3.x = table1.a;

--step4: 查询 t3；expect: 返回剩余行
SELECT * FROM t3;

--step5: 清理临时表；expect: 成功
DROP TABLE t1;
DROP TABLE t3;