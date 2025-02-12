-- @testpoint: Regress, Function, Executor_Limit, LIMIT 5 OFFSET 900 查询
-- @owner: sunhuiying 
--step1：创建表 onek；expect：成功
CREATE TABLE onek (
    unique1 int,
    unique2 int,
    stringu1 text
);

--step2：插入测试数据；expect：成功
INSERT INTO onek (unique1, unique2, stringu1) VALUES
(1, 1, 'a'), (2, 2, 'b'), (3, 3, 'c'), (4, 4, 'd'), (5, 5, 'e'),
(6, 6, 'f'), (7, 7, 'g'), (8, 8, 'h'), (9, 9, 'i'), (10, 10, 'j');

--step3：查询 onek 表，ORDER BY unique1，LIMIT 5 OFFSET 900；expect：返回5行数据
SELECT ''::text AS five, unique1, unique2, stringu1
	FROM onek
	ORDER BY unique1 LIMIT 5 OFFSET 900;
-- expect: 返回5行数据，按 unique1 排序，跳过前900行

--step4：清理环境；expect：成功
DROP TABLE onek;