-- @testpoint: Regress, Function, Executor_Limit, LIMIT 2 查询
-- @owner: sunhuiying 
--step1：创建表 onek；expect：成功
DROP TABLE IF EXISTS onek;
CREATE TABLE onek (
    unique1 int,
    unique2 int,
    stringu1 text
);

--step2：插入测试数据；expect：成功
INSERT INTO onek (unique1, unique2, stringu1) VALUES
(51, 1, 'a'), (52, 2, 'b'), (53, 3, 'c'), (54, 4, 'd'), (55, 5, 'e'),
(56, 6, 'f'), (57, 7, 'g'), (58, 8, 'h'), (59, 9, 'i'), (60, 10, 'j');

--step3：查询 unique1 > 50 的数据，LIMIT 2；expect：返回2行数据
SELECT ''::text AS two, unique1, unique2, stringu1
	FROM onek WHERE unique1 > 50
	ORDER BY unique1 LIMIT 2;
-- expect: 返回2行数据，按 unique1 排序

--step4：清理环境；expect：成功
DROP TABLE onek;