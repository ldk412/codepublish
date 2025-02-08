-- @testpoint: Regress, Function, SQL_Join, 条件推送测试
-- @owner: sunhuiying 
--step1: 创建临时表 a、b、c 和 d；expect: 成功
CREATE TEMP TABLE a (id INT PRIMARY KEY, b_id INT);
CREATE TEMP TABLE b (id INT PRIMARY KEY, c_id INT);
CREATE TEMP TABLE c (id INT PRIMARY KEY);
CREATE TEMP TABLE d (a INT, b INT);

--step2: 插入数据；expect: 成功
INSERT INTO a VALUES (0, 0), (1, NULL);
INSERT INTO b VALUES (0, 0), (1, NULL);
INSERT INTO c VALUES (0), (1);
INSERT INTO d VALUES (1, 3), (2, 2), (3, 1);

--step3: 查询数据；expect: 返回 3 行
SELECT a.* FROM a LEFT JOIN b ON a.b_id = b.id;

--step4: 查询数据；expect: 返回 2 行
SELECT b.* FROM b LEFT JOIN c ON b.c_id = c.id;

--step5: 查询数据；expect: 返回 3 行
SELECT a.* FROM a LEFT JOIN (b LEFT JOIN c ON b.c_id = c.id) ON a.b_id = b.id;

--step6: 清理临时表；expect: 成功
DROP TABLE a;
DROP TABLE b;
DROP TABLE c;
DROP TABLE d;