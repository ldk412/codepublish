-- @testpoint: Regress, Function, SQL_Join, LEFT JOIN 和 RIGHT JOIN 的回归测试
-- @owner: sunhuiying 
--step1: 创建临时表 tt1 和 tt2；expect: 成功
CREATE TEMP TABLE tt1 (tt1_id INT, joincol INT);
CREATE TEMP TABLE tt2 (tt2_id INT, joincol INT);

--step2: 插入数据；expect: 成功
INSERT INTO tt1 VALUES (1, 11), (2, NULL);
INSERT INTO tt2 VALUES (21, 11), (22, 11);

--step3: 设置参数；expect: 成功
SET enable_hashjoin TO off;
SET enable_nestloop TO off;

--step4: 执行 LEFT JOIN 查询；expect: 返回连接结果
SELECT tt1.*, tt2.* FROM tt1 LEFT JOIN tt2 ON tt1.joincol = tt2.joincol;

--step5: 执行 RIGHT JOIN 查询；expect: 返回连接结果
SELECT tt1.*, tt2.* FROM tt2 RIGHT JOIN tt1 ON tt1.joincol = tt2.joincol;

--step6: 重置参数；expect: 成功
RESET enable_hashjoin;
RESET enable_nestloop;

--step7: 清理临时表；expect: 成功
DROP TABLE tt1;
DROP TABLE tt2;