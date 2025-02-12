-- @testpoint: Regress, Function, Executor_Limit, LIMIT 20 OFFSET 39 查询（降序）
-- @owner: sunhuiying 
--step1：创建表 onek；expect：成功
CREATE TABLE onek (
    unique1 int,
    unique2 int,
    stringu1 text
);

--step2：插入测试数据；expect：成功
INSERT INTO onek (unique1, unique2, stringu1) VALUES
(49, 1, 'a'), (48, 2, 'b'), (47, 3, 'c'), (46, 4, 'd'), (45, 5, 'e'),
(44, 6, 'f'), (43, 7, 'g'), (42, 8, 'h'), (41, 9, 'i'), (40, 10, 'j');

--step3：查询 unique1 < 50 的数据，ORDER BY unique1 DESC，LIMIT 20 OFFSET 39；expect：返回20行数据
SELECT ''::text AS eleven, unique1, unique2, stringu1
	FROM onek WHERE unique1 < 50
	ORDER BY unique1 DESC LIMIT 20 OFFSET 39;
-- expect: 返回20行数据，按 unique1 降序排序，跳过前39行

--step4：清理环境；expect：成功
DROP TABLE onek;