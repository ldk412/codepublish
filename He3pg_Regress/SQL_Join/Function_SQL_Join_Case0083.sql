-- @testpoint: Regress, Function, SQL_Join, 联合操作测试
-- @owner: sunhuiying 
--step1: 创建临时表 a、b 和 c；expect: 成功
CREATE TEMP TABLE a (id INT PRIMARY KEY);
CREATE TEMP TABLE b (id INT PRIMARY KEY, a_id INT);
CREATE TEMP TABLE c (id INT PRIMARY KEY);

--step2: 插入数据；expect: 成功
INSERT INTO a VALUES (0), (1);
INSERT INTO b VALUES (0, 0), (1, NULL), (2, 2);

--step3: 查询数据；expect: 返回 1 行
SELECT * FROM b LEFT JOIN a ON (b.a_id = a.id) WHERE (a.id IS NULL OR a.id > 0);

--step4: 查询数据；expect: 返回 1 行
SELECT b.* FROM b LEFT JOIN a ON (b.a_id = a.id) WHERE (a.id IS NULL OR a.id > 0);

--step5: 清理临时表；expect: 成功
DROP TABLE a;
DROP TABLE b;
DROP TABLE c;