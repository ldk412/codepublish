-- @testpoint: Regress, Function, Executor_Limit, FETCH FIRST 2 ROW WITH TIES 和 LIMIT 结合测试（成功）
-- @owner: sunhuiying 
--step1：创建表 onek；expect：成功
CREATE TABLE onek (
    unique1 int,
    unique2 int,
    stringu1 text
);

--step2：插入测试数据；expect：成功
INSERT INTO onek (unique1, unique2, stringu1) VALUES
(51, 1, 'a'), (52, 2, 'b'), (53, 3, 'c'), (54, 4, 'd'), (55, 5, 'e');

--step3：查询 onek 表，WHERE unique1 > 50，ORDER BY unique1 FETCH FIRST 2 ROW WITH TIES；expect：成功
SELECT ''::text AS two, unique1, unique2, stringu1
	FROM onek WHERE unique1 > 50
	ORDER BY unique1 FETCH FIRST 2 ROW WITH TIES;
-- expect: 返回2行数据及WITH TIES的数据

--step4：清理环境；expect：成功
DROP TABLE onek;