-- @testpoint: Regress, Function, SQL_Join, 非规范化合并测试
-- @owner: sunhuiying 
--step1: 创建临时表 a 和 b；expect: 成功
CREATE TEMP TABLE a (i INT);
CREATE TEMP TABLE b (x INT, y INT);

--step2: 合并查询；expect: 返回 0 行
SELECT * FROM a LEFT JOIN b ON i = x AND i = y AND x = i;

--step3: 清理临时表；expect: 成功
DROP TABLE a;
DROP TABLE b;