-- @testpoint: Regress, Function, Executor_Limit, LIMIT 3 OFFSET 20 查询
-- @owner: sunhuiying 
--step1：创建表 onek；expect：成功
CREATE TABLE onek (
    unique1 int,
    unique2 int,
    stringu1 text
);

--step2：插入测试数据；expect：成功
INSERT INTO onek (unique1, unique2, stringu1) VALUES
(101, 1, 'a'), (102, 2, 'b'), (103, 3, 'c'), (104, 4, 'd'), (105, 5, 'e'),
(106, 6, 'f'), (107, 7, 'g'), (108, 8, 'h'), (109, 9, 'i'), (110, 10, 'j');

--step3：查询 unique1 > 100 的数据，LIMIT 3 OFFSET 20；expect：返回3行数据
SELECT ''::text AS three, unique1, unique2, stringu1
	FROM onek WHERE unique1 > 100
	ORDER BY unique1 LIMIT 3 OFFSET 20;
-- expect: 返回3行数据，按 unique1 排序，跳过前20行

--step4：清理环境；expect：成功
DROP TABLE onek;