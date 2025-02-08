-- @testpoint: Regress, Function, SQL_Join, DELETE 使用自连接
-- @owner: sunhuiying 
--step1: 创建临时表 t3；expect: 成功
CREATE TEMP TABLE t3 (x INT, y INT);

--step2: 插入数据；expect: 成功
INSERT INTO t3 VALUES (5, 20), (6, 7), (7, 8), (500, 100);

--step3: 执行 DELETE 操作；expect: 删除 t3 中 x 和 y 相等的行
DELETE FROM t3 USING t3 t3_other WHERE t3.x = t3_other.x AND t3.y = t3_other.y;

--step4: 查询 t3；expect: 返回剩余行
SELECT * FROM t3;

--step5: 清理临时表；expect: 成功
DROP TABLE t3;