-- @testpoint: Regress, Function, Executor_Limit, LIMIT 5 查询（范围条件）
-- @owner: sunhuiying 
--step1：创建表 onek；expect：成功
CREATE TABLE onek (
    unique1 int,
    unique2 int,
    stringu1 text
);

--step2：插入测试数据；expect：成功
INSERT INTO onek (unique1, unique2, stringu1) VALUES
(61, 1, 'a'), (62, 2, 'b'), (63, 3, 'c'), (64, 4, 'd'), (65, 5, 'e'),
(66, 6, 'f'), (67, 7, 'g'), (68, 8, 'h'), (69, 9, 'i'), (70, 10, 'j');

--step3：查询 unique1 > 60 AND unique1 < 63 的数据，LIMIT 5；expect：返回最多5行数据
SELECT ''::text AS two, unique1, unique2, stringu1
	FROM onek WHERE unique1 > 60 AND unique1 < 63
	ORDER BY unique1 LIMIT 5;
-- expect: 返回最多5行数据，按 unique1 排序

--step4：清理环境；expect：成功
DROP TABLE onek;